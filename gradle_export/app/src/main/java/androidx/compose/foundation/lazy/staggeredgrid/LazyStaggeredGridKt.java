package androidx.compose.foundation.lazy.staggeredgrid;

import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.ScrollingContainerKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.ScrollableDefaults;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsModifierLocalKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutMeasureScope;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticState;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticsKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.GraphicsContext;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.unit.Constraints;
import androidx.compose.ui.unit.Dp;
import androidx.mediarouter.media.MediaRouterJellybean;
import androidx.profileinstaller.ProfileVerifier;
import com.facebook.internal.ServerProtocol;
import com.ibm.icu.impl.RBBIDataWrapper;
import com.ibm.icu.impl.UCharacterProperty;
import com.ibm.icu.impl.coll.CollationFastLatin;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import net.zetetic.database.sqlcipher.SQLiteDatabase;

/* JADX INFO: compiled from: LazyStaggeredGrid.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000R\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0093\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\r2\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\b\b\u0002\u0010\u0013\u001a\u00020\u00142\b\b\u0002\u0010\u0015\u001a\u00020\u00142\u0017\u0010\u0016\u001a\u0013\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00010\u0017¢\u0006\u0002\b\u0019H\u0001ø\u0001\u0000¢\u0006\u0004\b\u001a\u0010\u001b\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\u001c"}, d2 = {"LazyStaggeredGrid", "", ServerProtocol.DIALOG_PARAM_STATE, "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridState;", "orientation", "Landroidx/compose/foundation/gestures/Orientation;", "slots", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyGridStaggeredGridSlotsProvider;", "modifier", "Landroidx/compose/ui/Modifier;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "reverseLayout", "", "flingBehavior", "Landroidx/compose/foundation/gestures/FlingBehavior;", "userScrollEnabled", "overscrollEffect", "Landroidx/compose/foundation/OverscrollEffect;", "mainAxisSpacing", "Landroidx/compose/ui/unit/Dp;", "crossAxisSpacing", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridScope;", "Lkotlin/ExtensionFunctionType;", "LazyStaggeredGrid-w41Enmo", "(Landroidx/compose/foundation/lazy/staggeredgrid/LazyStaggeredGridState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/foundation/lazy/staggeredgrid/LazyGridStaggeredGridSlotsProvider;Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;ZLandroidx/compose/foundation/gestures/FlingBehavior;ZLandroidx/compose/foundation/OverscrollEffect;FFLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class LazyStaggeredGridKt {
    /* JADX WARN: Code duplicated, block: B:101:0x011e  */
    /* JADX WARN: Code duplicated, block: B:102:0x0121  */
    /* JADX WARN: Code duplicated, block: B:104:0x0125  */
    /* JADX WARN: Code duplicated, block: B:106:0x012f  */
    /* JADX WARN: Code duplicated, block: B:107:0x0132  */
    /* JADX WARN: Code duplicated, block: B:112:0x013f  */
    /* JADX WARN: Code duplicated, block: B:113:0x0146  */
    /* JADX WARN: Code duplicated, block: B:115:0x014a  */
    /* JADX WARN: Code duplicated, block: B:117:0x0154  */
    /* JADX WARN: Code duplicated, block: B:118:0x0157  */
    /* JADX WARN: Code duplicated, block: B:120:0x015c  */
    /* JADX WARN: Code duplicated, block: B:123:0x0166  */
    /* JADX WARN: Code duplicated, block: B:124:0x0169  */
    /* JADX WARN: Code duplicated, block: B:126:0x016d  */
    /* JADX WARN: Code duplicated, block: B:128:0x0173  */
    /* JADX WARN: Code duplicated, block: B:129:0x0176  */
    /* JADX WARN: Code duplicated, block: B:133:0x0188  */
    /* JADX WARN: Code duplicated, block: B:137:0x0191  */
    /* JADX WARN: Code duplicated, block: B:140:0x019b  */
    /* JADX WARN: Code duplicated, block: B:142:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:149:0x01c5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:150:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:151:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:153:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:154:0x01da  */
    /* JADX WARN: Code duplicated, block: B:156:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:159:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:160:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:163:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:166:0x01f7  */
    /* JADX WARN: Code duplicated, block: B:167:0x01fd  */
    /* JADX WARN: Code duplicated, block: B:169:0x0201  */
    /* JADX WARN: Code duplicated, block: B:170:0x0207  */
    /* JADX WARN: Code duplicated, block: B:174:0x0218  */
    /* JADX WARN: Code duplicated, block: B:177:0x0245  */
    /* JADX WARN: Code duplicated, block: B:180:0x02bc  */
    /* JADX WARN: Code duplicated, block: B:181:0x02db  */
    /* JADX WARN: Code duplicated, block: B:184:0x035c  */
    /* JADX WARN: Code duplicated, block: B:186:0x036b  */
    /* JADX WARN: Code duplicated, block: B:189:0x037e  */
    /* JADX WARN: Code duplicated, block: B:191:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x0088  */
    /* JADX WARN: Code duplicated, block: B:50:0x008b  */
    /* JADX WARN: Code duplicated, block: B:52:0x008f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0097  */
    /* JADX WARN: Code duplicated, block: B:55:0x009a  */
    /* JADX WARN: Code duplicated, block: B:60:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:61:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:63:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:65:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:66:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:70:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:72:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:75:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:77:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:80:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:81:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:83:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:85:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:86:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:90:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:91:0x0102  */
    /* JADX WARN: Code duplicated, block: B:93:0x0106  */
    /* JADX WARN: Code duplicated, block: B:95:0x010e  */
    /* JADX WARN: Code duplicated, block: B:96:0x0111  */
    /* JADX INFO: renamed from: LazyStaggeredGrid-w41Enmo, reason: not valid java name */
    public static final void m979LazyStaggeredGridw41Enmo(final LazyStaggeredGridState lazyStaggeredGridState, final Orientation orientation, final LazyGridStaggeredGridSlotsProvider lazyGridStaggeredGridSlotsProvider, Modifier modifier, PaddingValues paddingValues, boolean z, FlingBehavior flingBehavior, boolean z2, final OverscrollEffect overscrollEffect, float f, float f2, final Function1<? super LazyStaggeredGridScope, Unit> function1, Composer composer, final int i, final int i2, final int i3) {
        int i4;
        Modifier modifier2;
        int i5;
        final PaddingValues paddingValues2;
        int i6;
        int i7;
        boolean z3;
        int i8;
        FlingBehavior flingBehavior2;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        boolean z4;
        final boolean z5;
        final float f3;
        Composer composer2;
        final boolean z6;
        final Modifier modifier3;
        final float f4;
        final FlingBehavior flingBehavior3;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Modifier.Companion companion;
        PaddingValues paddingValuesM756PaddingValues0680j_4;
        FlingBehavior flingBehavior4;
        boolean z7;
        float fM6822constructorimpl;
        float fM6822constructorimpl2;
        Modifier modifier4;
        PaddingValues paddingValues3;
        FlingBehavior flingBehavior5;
        boolean z8;
        float f5;
        int i19;
        Object objRememberedValue;
        Modifier.Companion companionLazyLayoutBeyondBoundsModifier;
        int i20;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1904835166);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(LazyStaggeredGrid)P(10,6,9,5,1,8,3,11,7,4:c#ui.unit.Dp,2:c#ui.unit.Dp)63@2871L55,64@2952L24,65@3024L7,67@3064L310,79@3399L60,98@4046L302,93@3877L1173:LazyStaggeredGrid.kt#fzvcnm");
        if ((i3 & 1) != 0) {
            i4 = i | 6;
        } else if ((i & 6) == 0) {
            i4 = (composerStartRestartGroup.changed(lazyStaggeredGridState) ? 4 : 2) | i;
        } else {
            i4 = i;
        }
        if ((i3 & 2) != 0) {
            i4 |= 48;
        } else if ((i & 48) == 0) {
            i4 |= composerStartRestartGroup.changed(orientation) ? 32 : 16;
        }
        if ((i3 & 4) != 0) {
            i4 |= CollationFastLatin.LATIN_LIMIT;
        } else if ((i & CollationFastLatin.LATIN_LIMIT) == 0) {
            i4 |= (i & 512) == 0 ? composerStartRestartGroup.changed(lazyGridStaggeredGridSlotsProvider) : composerStartRestartGroup.changedInstance(lazyGridStaggeredGridSlotsProvider) ? 256 : 128;
        }
        int i21 = i3 & 8;
        if (i21 == 0) {
            if ((i & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                modifier2 = modifier;
                i4 |= composerStartRestartGroup.changed(modifier2) ? 2048 : 1024;
            }
            i5 = i3 & 16;
            if (i5 != 0) {
                if ((i & 24576) == 0) {
                    paddingValues2 = paddingValues;
                    if (composerStartRestartGroup.changed(paddingValues2)) {
                        i6 = 16384;
                    } else {
                        i6 = 8192;
                    }
                    i4 |= i6;
                }
                i7 = i3 & 32;
                if (i7 != 0) {
                    i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    z3 = z;
                } else {
                    z3 = z;
                    if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(z3)) {
                            i8 = 131072;
                        } else {
                            i8 = 65536;
                        }
                        i4 |= i8;
                    }
                }
                if ((i & 1572864) == 0) {
                    flingBehavior2 = flingBehavior;
                    if ((i3 & 64) == 0 || !composerStartRestartGroup.changed(flingBehavior2)) {
                        i20 = 524288;
                    } else {
                        i20 = 1048576;
                    }
                    i4 |= i20;
                } else {
                    flingBehavior2 = flingBehavior;
                }
                i9 = i3 & 128;
                if (i9 != 0) {
                    i4 |= 12582912;
                } else if ((i & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(z2)) {
                        i10 = 8388608;
                    } else {
                        i10 = 4194304;
                    }
                    i4 |= i10;
                }
                if ((i3 & 256) != 0) {
                    if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changed(overscrollEffect)) {
                            i11 = 67108864;
                        } else {
                            i11 = 33554432;
                        }
                        i4 |= i11;
                    }
                    i12 = i3 & 512;
                    if (i12 != 0) {
                        if ((i & 805306368) == 0) {
                            if (composerStartRestartGroup.changed(f)) {
                                i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                            } else {
                                i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                            }
                            i4 |= i13;
                        }
                        i14 = i3 & 1024;
                        if (i14 != 0) {
                            i15 = i2 | 6;
                        } else if ((i2 & 6) == 0) {
                            if (composerStartRestartGroup.changed(f2)) {
                                i16 = 4;
                            } else {
                                i16 = 2;
                            }
                            i15 = i2 | i16;
                        } else {
                            i15 = i2;
                        }
                        if ((i3 & 2048) != 0) {
                            i15 |= 48;
                        } else if ((i2 & 48) == 0) {
                            if (composerStartRestartGroup.changedInstance(function1)) {
                                i17 = 32;
                            } else {
                                i17 = 16;
                            }
                            i15 |= i17;
                        }
                        i18 = i15;
                        if ((i4 & 306783379) == 306783378 || (i18 & 19) != 18) {
                            z4 = true;
                        } else {
                            z4 = false;
                        }
                        if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                            composerStartRestartGroup.startDefaults();
                            ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                            if ((i & 1) != 0 || composerStartRestartGroup.getDefaultsInvalid()) {
                                if (i21 != 0) {
                                    companion = Modifier.INSTANCE;
                                } else {
                                    companion = modifier2;
                                }
                                if (i5 != 0) {
                                    paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                                } else {
                                    paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                                }
                                if (i7 != 0) {
                                    z3 = false;
                                }
                                if ((i3 & 64) != 0) {
                                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                    i4 &= -3670017;
                                } else {
                                    flingBehavior4 = flingBehavior2;
                                }
                                z7 = i9 == 0 ? z2 : true;
                                if (i12 != 0) {
                                    fM6822constructorimpl = Dp.m6822constructorimpl(0);
                                } else {
                                    fM6822constructorimpl = f;
                                }
                                if (i14 != 0) {
                                    fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                                } else {
                                    fM6822constructorimpl2 = f2;
                                }
                                modifier4 = companion;
                                paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                                flingBehavior5 = flingBehavior4;
                                z8 = z3;
                                f5 = fM6822constructorimpl;
                            } else {
                                composerStartRestartGroup.skipToGroupEnd();
                                if ((i3 & 64) != 0) {
                                    i4 &= -3670017;
                                }
                                z7 = z2;
                                fM6822constructorimpl2 = f2;
                                paddingValues3 = paddingValues2;
                                z8 = z3;
                                flingBehavior5 = flingBehavior2;
                                modifier4 = modifier2;
                                f5 = f;
                            }
                            composerStartRestartGroup.endDefaults();
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                            }
                            i19 = i4 & 14;
                            Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                                objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                            }
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            ProvidableCompositionLocal<GraphicsContext> localGraphicsContext = CompositionLocalsKt.getLocalGraphicsContext();
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                            Object objConsume = composerStartRestartGroup.consume(localGraphicsContext);
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            int i22 = i4 >> 6;
                            int i23 = i4 >> 12;
                            int i24 = i4;
                            float f6 = fM6822constructorimpl2;
                            Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda, paddingValues3, z8, orientation, f5, f6, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i22 & 7168) | (i22 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i23 & 458752) | ((i18 << 18) & 3670016));
                            PaddingValues paddingValues4 = paddingValues3;
                            float f7 = f5;
                            LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i23 & 112) | i19);
                            if (z7) {
                                composerStartRestartGroup.startReplaceGroup(1913386186);
                                ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                                companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                                composerStartRestartGroup.endReplaceGroup();
                            } else {
                                composerStartRestartGroup.startReplaceGroup(1913691040);
                                composerStartRestartGroup.endReplaceGroup();
                                companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                            }
                            boolean z9 = z8;
                            boolean z10 = z7;
                            FlingBehavior flingBehavior6 = flingBehavior5;
                            Modifier modifierScrollingContainer = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState, orientation, z10, z9, composerStartRestartGroup, (i24 & 458752) | ((i24 << 6) & 7168) | ((i24 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z10, z9, flingBehavior6, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                            flingBehavior2 = flingBehavior6;
                            LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda, modifierScrollingContainer, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE, composerStartRestartGroup, 0, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            composer2 = composerStartRestartGroup;
                            modifier3 = modifier4;
                            z5 = z10;
                            paddingValues2 = paddingValues4;
                            f3 = f7;
                            f4 = f6;
                            z6 = z9;
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            z5 = z2;
                            f3 = f;
                            composer2 = composerStartRestartGroup;
                            z6 = z3;
                            modifier3 = modifier2;
                            f4 = f2;
                        }
                        flingBehavior3 = flingBehavior2;
                        scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(2);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                    invoke(composer3, num.intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer3, int i25) {
                                    LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                                }
                            });
                        }
                    }
                    i4 |= 805306368;
                    i14 = i3 & 1024;
                    if (i14 != 0) {
                        i15 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(f2)) {
                            i16 = 4;
                        } else {
                            i16 = 2;
                        }
                        i15 = i2 | i16;
                    } else {
                        i15 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i15 |= 48;
                    } else if ((i2 & 48) == 0) {
                        if (composerStartRestartGroup.changedInstance(function1)) {
                            i17 = 32;
                        } else {
                            i17 = 16;
                        }
                        i15 |= i17;
                    }
                    i18 = i15;
                    if ((i4 & 306783379) == 306783378) {
                        z4 = true;
                    } else {
                        z4 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                        if ((i & 1) != 0) {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        } else {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                        }
                        i19 = i4 & 14;
                        Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda2 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext2 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume2 = composerStartRestartGroup.consume(localGraphicsContext2);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i25 = i4 >> 6;
                        int i26 = i4 >> 12;
                        int i27 = i4;
                        float f8 = fM6822constructorimpl2;
                        Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE2 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda2, paddingValues3, z8, orientation, f5, f8, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume2, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i25 & 7168) | (i25 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i26 & 458752) | ((i18 << 18) & 3670016));
                        PaddingValues paddingValues5 = paddingValues3;
                        float f9 = f5;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState2 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i26 & 112) | i19);
                        if (z7) {
                            composerStartRestartGroup.startReplaceGroup(1913386186);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(1913691040);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z11 = z8;
                        boolean z12 = z7;
                        FlingBehavior flingBehavior7 = flingBehavior5;
                        Modifier modifierScrollingContainer2 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda2, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState2, orientation, z12, z11, composerStartRestartGroup, (i27 & 458752) | ((i27 << 6) & 7168) | ((i27 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z12, z11, flingBehavior7, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                        flingBehavior2 = flingBehavior7;
                        LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda2, modifierScrollingContainer2, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE2, composerStartRestartGroup, 0, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        composer2 = composerStartRestartGroup;
                        modifier3 = modifier4;
                        z5 = z12;
                        paddingValues2 = paddingValues5;
                        f3 = f9;
                        f4 = f8;
                        z6 = z11;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        z5 = z2;
                        f3 = f;
                        composer2 = composerStartRestartGroup;
                        z6 = z3;
                        modifier3 = modifier2;
                        f4 = f2;
                    }
                    flingBehavior3 = flingBehavior2;
                    scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                invoke(composer3, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i28) {
                                LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= RBBIDataWrapper.FORMAT_VERSION;
                i12 = i3 & 512;
                if (i12 != 0) {
                    if ((i & 805306368) == 0) {
                        if (composerStartRestartGroup.changed(f)) {
                            i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                        } else {
                            i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                        }
                        i4 |= i13;
                    }
                    i14 = i3 & 1024;
                    if (i14 != 0) {
                        i15 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(f2)) {
                            i16 = 4;
                        } else {
                            i16 = 2;
                        }
                        i15 = i2 | i16;
                    } else {
                        i15 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i15 |= 48;
                    } else if ((i2 & 48) == 0) {
                        if (composerStartRestartGroup.changedInstance(function1)) {
                            i17 = 32;
                        } else {
                            i17 = 16;
                        }
                        i15 |= i17;
                    }
                    i18 = i15;
                    if ((i4 & 306783379) == 306783378) {
                        z4 = true;
                    } else {
                        z4 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                        if ((i & 1) != 0) {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        } else {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                        }
                        i19 = i4 & 14;
                        Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda3 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext3 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume3 = composerStartRestartGroup.consume(localGraphicsContext3);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i28 = i4 >> 6;
                        int i29 = i4 >> 12;
                        int i210 = i4;
                        float f10 = fM6822constructorimpl2;
                        Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE3 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda3, paddingValues3, z8, orientation, f5, f10, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume3, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i28 & 7168) | (i28 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i29 & 458752) | ((i18 << 18) & 3670016));
                        PaddingValues paddingValues6 = paddingValues3;
                        float f11 = f5;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState3 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i29 & 112) | i19);
                        if (z7) {
                            composerStartRestartGroup.startReplaceGroup(1913386186);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(1913691040);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z13 = z8;
                        boolean z14 = z7;
                        FlingBehavior flingBehavior8 = flingBehavior5;
                        Modifier modifierScrollingContainer3 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda3, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState3, orientation, z14, z13, composerStartRestartGroup, (i210 & 458752) | ((i210 << 6) & 7168) | ((i210 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z14, z13, flingBehavior8, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                        flingBehavior2 = flingBehavior8;
                        LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda3, modifierScrollingContainer3, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE3, composerStartRestartGroup, 0, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        composer2 = composerStartRestartGroup;
                        modifier3 = modifier4;
                        z5 = z14;
                        paddingValues2 = paddingValues6;
                        f3 = f11;
                        f4 = f10;
                        z6 = z13;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        z5 = z2;
                        f3 = f;
                        composer2 = composerStartRestartGroup;
                        z6 = z3;
                        modifier3 = modifier2;
                        f4 = f2;
                    }
                    flingBehavior3 = flingBehavior2;
                    scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                invoke(composer3, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i211) {
                                LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= 805306368;
                i14 = i3 & 1024;
                if (i14 != 0) {
                    i15 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(f2)) {
                        i16 = 4;
                    } else {
                        i16 = 2;
                    }
                    i15 = i2 | i16;
                } else {
                    i15 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i15 |= 48;
                } else if ((i2 & 48) == 0) {
                    if (composerStartRestartGroup.changedInstance(function1)) {
                        i17 = 32;
                    } else {
                        i17 = 16;
                    }
                    i15 |= i17;
                }
                i18 = i15;
                if ((i4 & 306783379) == 306783378) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                    if ((i & 1) != 0) {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    } else {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                    }
                    i19 = i4 & 14;
                    Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda4 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext4 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume4 = composerStartRestartGroup.consume(localGraphicsContext4);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i211 = i4 >> 6;
                    int i212 = i4 >> 12;
                    int i213 = i4;
                    float f12 = fM6822constructorimpl2;
                    Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE4 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda4, paddingValues3, z8, orientation, f5, f12, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume4, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i211 & 7168) | (i211 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i212 & 458752) | ((i18 << 18) & 3670016));
                    PaddingValues paddingValues7 = paddingValues3;
                    float f13 = f5;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState4 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i212 & 112) | i19);
                    if (z7) {
                        composerStartRestartGroup.startReplaceGroup(1913386186);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1913691040);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z15 = z8;
                    boolean z16 = z7;
                    FlingBehavior flingBehavior9 = flingBehavior5;
                    Modifier modifierScrollingContainer4 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda4, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState4, orientation, z16, z15, composerStartRestartGroup, (i213 & 458752) | ((i213 << 6) & 7168) | ((i213 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z16, z15, flingBehavior9, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                    flingBehavior2 = flingBehavior9;
                    LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda4, modifierScrollingContainer4, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE4, composerStartRestartGroup, 0, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    composer2 = composerStartRestartGroup;
                    modifier3 = modifier4;
                    z5 = z16;
                    paddingValues2 = paddingValues7;
                    f3 = f13;
                    f4 = f12;
                    z6 = z15;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    z5 = z2;
                    f3 = f;
                    composer2 = composerStartRestartGroup;
                    z6 = z3;
                    modifier3 = modifier2;
                    f4 = f2;
                }
                flingBehavior3 = flingBehavior2;
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                            invoke(composer3, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i214) {
                            LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 24576;
            paddingValues2 = paddingValues;
            i7 = i3 & 32;
            if (i7 != 0) {
                i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                z3 = z;
            } else {
                z3 = z;
                if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(z3)) {
                        i8 = 131072;
                    } else {
                        i8 = 65536;
                    }
                    i4 |= i8;
                }
            }
            if ((i & 1572864) == 0) {
                flingBehavior2 = flingBehavior;
                if ((i3 & 64) == 0) {
                    i20 = 524288;
                } else {
                    i20 = 524288;
                }
                i4 |= i20;
            } else {
                flingBehavior2 = flingBehavior;
            }
            i9 = i3 & 128;
            if (i9 != 0) {
                i4 |= 12582912;
            } else if ((i & 12582912) == 0) {
                if (composerStartRestartGroup.changed(z2)) {
                    i10 = 8388608;
                } else {
                    i10 = 4194304;
                }
                i4 |= i10;
            }
            if ((i3 & 256) != 0) {
                if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changed(overscrollEffect)) {
                        i11 = 67108864;
                    } else {
                        i11 = 33554432;
                    }
                    i4 |= i11;
                }
                i12 = i3 & 512;
                if (i12 != 0) {
                    if ((i & 805306368) == 0) {
                        if (composerStartRestartGroup.changed(f)) {
                            i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                        } else {
                            i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                        }
                        i4 |= i13;
                    }
                    i14 = i3 & 1024;
                    if (i14 != 0) {
                        i15 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(f2)) {
                            i16 = 4;
                        } else {
                            i16 = 2;
                        }
                        i15 = i2 | i16;
                    } else {
                        i15 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i15 |= 48;
                    } else if ((i2 & 48) == 0) {
                        if (composerStartRestartGroup.changedInstance(function1)) {
                            i17 = 32;
                        } else {
                            i17 = 16;
                        }
                        i15 |= i17;
                    }
                    i18 = i15;
                    if ((i4 & 306783379) == 306783378) {
                        z4 = true;
                    } else {
                        z4 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                        if ((i & 1) != 0) {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        } else {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                        }
                        i19 = i4 & 14;
                        Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda5 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext5 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume5 = composerStartRestartGroup.consume(localGraphicsContext5);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i214 = i4 >> 6;
                        int i215 = i4 >> 12;
                        int i216 = i4;
                        float f14 = fM6822constructorimpl2;
                        Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE5 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda5, paddingValues3, z8, orientation, f5, f14, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume5, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i214 & 7168) | (i214 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i215 & 458752) | ((i18 << 18) & 3670016));
                        PaddingValues paddingValues8 = paddingValues3;
                        float f15 = f5;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState5 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i215 & 112) | i19);
                        if (z7) {
                            composerStartRestartGroup.startReplaceGroup(1913386186);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(1913691040);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z17 = z8;
                        boolean z18 = z7;
                        FlingBehavior flingBehavior10 = flingBehavior5;
                        Modifier modifierScrollingContainer5 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda5, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState5, orientation, z18, z17, composerStartRestartGroup, (i216 & 458752) | ((i216 << 6) & 7168) | ((i216 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z18, z17, flingBehavior10, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                        flingBehavior2 = flingBehavior10;
                        LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda5, modifierScrollingContainer5, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE5, composerStartRestartGroup, 0, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        composer2 = composerStartRestartGroup;
                        modifier3 = modifier4;
                        z5 = z18;
                        paddingValues2 = paddingValues8;
                        f3 = f15;
                        f4 = f14;
                        z6 = z17;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        z5 = z2;
                        f3 = f;
                        composer2 = composerStartRestartGroup;
                        z6 = z3;
                        modifier3 = modifier2;
                        f4 = f2;
                    }
                    flingBehavior3 = flingBehavior2;
                    scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                invoke(composer3, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i217) {
                                LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= 805306368;
                i14 = i3 & 1024;
                if (i14 != 0) {
                    i15 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(f2)) {
                        i16 = 4;
                    } else {
                        i16 = 2;
                    }
                    i15 = i2 | i16;
                } else {
                    i15 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i15 |= 48;
                } else if ((i2 & 48) == 0) {
                    if (composerStartRestartGroup.changedInstance(function1)) {
                        i17 = 32;
                    } else {
                        i17 = 16;
                    }
                    i15 |= i17;
                }
                i18 = i15;
                if ((i4 & 306783379) == 306783378) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                    if ((i & 1) != 0) {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    } else {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                    }
                    i19 = i4 & 14;
                    Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda6 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext6 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume6 = composerStartRestartGroup.consume(localGraphicsContext6);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i217 = i4 >> 6;
                    int i218 = i4 >> 12;
                    int i219 = i4;
                    float f16 = fM6822constructorimpl2;
                    Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE6 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda6, paddingValues3, z8, orientation, f5, f16, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume6, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i217 & 7168) | (i217 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i218 & 458752) | ((i18 << 18) & 3670016));
                    PaddingValues paddingValues9 = paddingValues3;
                    float f17 = f5;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState6 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i218 & 112) | i19);
                    if (z7) {
                        composerStartRestartGroup.startReplaceGroup(1913386186);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1913691040);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z19 = z8;
                    boolean z110 = z7;
                    FlingBehavior flingBehavior11 = flingBehavior5;
                    Modifier modifierScrollingContainer6 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda6, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState6, orientation, z110, z19, composerStartRestartGroup, (i219 & 458752) | ((i219 << 6) & 7168) | ((i219 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z110, z19, flingBehavior11, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                    flingBehavior2 = flingBehavior11;
                    LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda6, modifierScrollingContainer6, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE6, composerStartRestartGroup, 0, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    composer2 = composerStartRestartGroup;
                    modifier3 = modifier4;
                    z5 = z110;
                    paddingValues2 = paddingValues9;
                    f3 = f17;
                    f4 = f16;
                    z6 = z19;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    z5 = z2;
                    f3 = f;
                    composer2 = composerStartRestartGroup;
                    z6 = z3;
                    modifier3 = modifier2;
                    f4 = f2;
                }
                flingBehavior3 = flingBehavior2;
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                            invoke(composer3, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i2110) {
                            LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= RBBIDataWrapper.FORMAT_VERSION;
            i12 = i3 & 512;
            if (i12 != 0) {
                if ((i & 805306368) == 0) {
                    if (composerStartRestartGroup.changed(f)) {
                        i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                    } else {
                        i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                    }
                    i4 |= i13;
                }
                i14 = i3 & 1024;
                if (i14 != 0) {
                    i15 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(f2)) {
                        i16 = 4;
                    } else {
                        i16 = 2;
                    }
                    i15 = i2 | i16;
                } else {
                    i15 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i15 |= 48;
                } else if ((i2 & 48) == 0) {
                    if (composerStartRestartGroup.changedInstance(function1)) {
                        i17 = 32;
                    } else {
                        i17 = 16;
                    }
                    i15 |= i17;
                }
                i18 = i15;
                if ((i4 & 306783379) == 306783378) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                    if ((i & 1) != 0) {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    } else {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                    }
                    i19 = i4 & 14;
                    Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda7 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext7 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume7 = composerStartRestartGroup.consume(localGraphicsContext7);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i2110 = i4 >> 6;
                    int i2111 = i4 >> 12;
                    int i2112 = i4;
                    float f18 = fM6822constructorimpl2;
                    Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE7 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda7, paddingValues3, z8, orientation, f5, f18, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume7, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i2110 & 7168) | (i2110 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i2111 & 458752) | ((i18 << 18) & 3670016));
                    PaddingValues paddingValues10 = paddingValues3;
                    float f19 = f5;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState7 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i2111 & 112) | i19);
                    if (z7) {
                        composerStartRestartGroup.startReplaceGroup(1913386186);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1913691040);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z111 = z8;
                    boolean z112 = z7;
                    FlingBehavior flingBehavior12 = flingBehavior5;
                    Modifier modifierScrollingContainer7 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda7, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState7, orientation, z112, z111, composerStartRestartGroup, (i2112 & 458752) | ((i2112 << 6) & 7168) | ((i2112 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z112, z111, flingBehavior12, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                    flingBehavior2 = flingBehavior12;
                    LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda7, modifierScrollingContainer7, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE7, composerStartRestartGroup, 0, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    composer2 = composerStartRestartGroup;
                    modifier3 = modifier4;
                    z5 = z112;
                    paddingValues2 = paddingValues10;
                    f3 = f19;
                    f4 = f18;
                    z6 = z111;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    z5 = z2;
                    f3 = f;
                    composer2 = composerStartRestartGroup;
                    z6 = z3;
                    modifier3 = modifier2;
                    f4 = f2;
                }
                flingBehavior3 = flingBehavior2;
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                            invoke(composer3, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i2113) {
                            LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 805306368;
            i14 = i3 & 1024;
            if (i14 != 0) {
                i15 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(f2)) {
                    i16 = 4;
                } else {
                    i16 = 2;
                }
                i15 = i2 | i16;
            } else {
                i15 = i2;
            }
            if ((i3 & 2048) != 0) {
                i15 |= 48;
            } else if ((i2 & 48) == 0) {
                if (composerStartRestartGroup.changedInstance(function1)) {
                    i17 = 32;
                } else {
                    i17 = 16;
                }
                i15 |= i17;
            }
            i18 = i15;
            if ((i4 & 306783379) == 306783378) {
                z4 = true;
            } else {
                z4 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                if ((i & 1) != 0) {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                } else {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                }
                i19 = i4 & 14;
                Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda8 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext8 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume8 = composerStartRestartGroup.consume(localGraphicsContext8);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i2113 = i4 >> 6;
                int i2114 = i4 >> 12;
                int i2115 = i4;
                float f110 = fM6822constructorimpl2;
                Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE8 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda8, paddingValues3, z8, orientation, f5, f110, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume8, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i2113 & 7168) | (i2113 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i2114 & 458752) | ((i18 << 18) & 3670016));
                PaddingValues paddingValues11 = paddingValues3;
                float f111 = f5;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState8 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i2114 & 112) | i19);
                if (z7) {
                    composerStartRestartGroup.startReplaceGroup(1913386186);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1913691040);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z113 = z8;
                boolean z114 = z7;
                FlingBehavior flingBehavior13 = flingBehavior5;
                Modifier modifierScrollingContainer8 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda8, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState8, orientation, z114, z113, composerStartRestartGroup, (i2115 & 458752) | ((i2115 << 6) & 7168) | ((i2115 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z114, z113, flingBehavior13, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                flingBehavior2 = flingBehavior13;
                LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda8, modifierScrollingContainer8, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE8, composerStartRestartGroup, 0, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                composer2 = composerStartRestartGroup;
                modifier3 = modifier4;
                z5 = z114;
                paddingValues2 = paddingValues11;
                f3 = f111;
                f4 = f110;
                z6 = z113;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                z5 = z2;
                f3 = f;
                composer2 = composerStartRestartGroup;
                z6 = z3;
                modifier3 = modifier2;
                f4 = f2;
            }
            flingBehavior3 = flingBehavior2;
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                        invoke(composer3, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer3, int i2116) {
                        LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
        modifier2 = modifier;
        i5 = i3 & 16;
        if (i5 != 0) {
            if ((i & 24576) == 0) {
                paddingValues2 = paddingValues;
                if (composerStartRestartGroup.changed(paddingValues2)) {
                    i6 = 16384;
                } else {
                    i6 = 8192;
                }
                i4 |= i6;
            }
            i7 = i3 & 32;
            if (i7 != 0) {
                i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                z3 = z;
            } else {
                z3 = z;
                if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(z3)) {
                        i8 = 131072;
                    } else {
                        i8 = 65536;
                    }
                    i4 |= i8;
                }
            }
            if ((i & 1572864) == 0) {
                flingBehavior2 = flingBehavior;
                if ((i3 & 64) == 0) {
                    i20 = 524288;
                } else {
                    i20 = 524288;
                }
                i4 |= i20;
            } else {
                flingBehavior2 = flingBehavior;
            }
            i9 = i3 & 128;
            if (i9 != 0) {
                i4 |= 12582912;
            } else if ((i & 12582912) == 0) {
                if (composerStartRestartGroup.changed(z2)) {
                    i10 = 8388608;
                } else {
                    i10 = 4194304;
                }
                i4 |= i10;
            }
            if ((i3 & 256) != 0) {
                if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changed(overscrollEffect)) {
                        i11 = 67108864;
                    } else {
                        i11 = 33554432;
                    }
                    i4 |= i11;
                }
                i12 = i3 & 512;
                if (i12 != 0) {
                    if ((i & 805306368) == 0) {
                        if (composerStartRestartGroup.changed(f)) {
                            i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                        } else {
                            i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                        }
                        i4 |= i13;
                    }
                    i14 = i3 & 1024;
                    if (i14 != 0) {
                        i15 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(f2)) {
                            i16 = 4;
                        } else {
                            i16 = 2;
                        }
                        i15 = i2 | i16;
                    } else {
                        i15 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i15 |= 48;
                    } else if ((i2 & 48) == 0) {
                        if (composerStartRestartGroup.changedInstance(function1)) {
                            i17 = 32;
                        } else {
                            i17 = 16;
                        }
                        i15 |= i17;
                    }
                    i18 = i15;
                    if ((i4 & 306783379) == 306783378) {
                        z4 = true;
                    } else {
                        z4 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                        if ((i & 1) != 0) {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        } else {
                            if (i21 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i5 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i7 != 0) {
                                z3 = false;
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i4 &= -3670017;
                            } else {
                                flingBehavior4 = flingBehavior2;
                            }
                            if (i9 == 0) {
                            }
                            if (i12 != 0) {
                                fM6822constructorimpl = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl = f;
                            }
                            if (i14 != 0) {
                                fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                            } else {
                                fM6822constructorimpl2 = f2;
                            }
                            modifier4 = companion;
                            paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                            flingBehavior5 = flingBehavior4;
                            z8 = z3;
                            f5 = fM6822constructorimpl;
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                        }
                        i19 = i4 & 14;
                        Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda9 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext9 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume9 = composerStartRestartGroup.consume(localGraphicsContext9);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i2116 = i4 >> 6;
                        int i2117 = i4 >> 12;
                        int i2118 = i4;
                        float f112 = fM6822constructorimpl2;
                        Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE9 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda9, paddingValues3, z8, orientation, f5, f112, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume9, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i2116 & 7168) | (i2116 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i2117 & 458752) | ((i18 << 18) & 3670016));
                        PaddingValues paddingValues12 = paddingValues3;
                        float f113 = f5;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState9 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i2117 & 112) | i19);
                        if (z7) {
                            composerStartRestartGroup.startReplaceGroup(1913386186);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(1913691040);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z115 = z8;
                        boolean z116 = z7;
                        FlingBehavior flingBehavior14 = flingBehavior5;
                        Modifier modifierScrollingContainer9 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda9, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState9, orientation, z116, z115, composerStartRestartGroup, (i2118 & 458752) | ((i2118 << 6) & 7168) | ((i2118 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z116, z115, flingBehavior14, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                        flingBehavior2 = flingBehavior14;
                        LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda9, modifierScrollingContainer9, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE9, composerStartRestartGroup, 0, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        composer2 = composerStartRestartGroup;
                        modifier3 = modifier4;
                        z5 = z116;
                        paddingValues2 = paddingValues12;
                        f3 = f113;
                        f4 = f112;
                        z6 = z115;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        z5 = z2;
                        f3 = f;
                        composer2 = composerStartRestartGroup;
                        z6 = z3;
                        modifier3 = modifier2;
                        f4 = f2;
                    }
                    flingBehavior3 = flingBehavior2;
                    scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                invoke(composer3, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i2119) {
                                LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= 805306368;
                i14 = i3 & 1024;
                if (i14 != 0) {
                    i15 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(f2)) {
                        i16 = 4;
                    } else {
                        i16 = 2;
                    }
                    i15 = i2 | i16;
                } else {
                    i15 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i15 |= 48;
                } else if ((i2 & 48) == 0) {
                    if (composerStartRestartGroup.changedInstance(function1)) {
                        i17 = 32;
                    } else {
                        i17 = 16;
                    }
                    i15 |= i17;
                }
                i18 = i15;
                if ((i4 & 306783379) == 306783378) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                    if ((i & 1) != 0) {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    } else {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                    }
                    i19 = i4 & 14;
                    Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda10 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext10 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume10 = composerStartRestartGroup.consume(localGraphicsContext10);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i2119 = i4 >> 6;
                    int i21110 = i4 >> 12;
                    int i21111 = i4;
                    float f114 = fM6822constructorimpl2;
                    Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE10 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda10, paddingValues3, z8, orientation, f5, f114, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume10, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i2119 & 7168) | (i2119 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i21110 & 458752) | ((i18 << 18) & 3670016));
                    PaddingValues paddingValues13 = paddingValues3;
                    float f115 = f5;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState10 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i21110 & 112) | i19);
                    if (z7) {
                        composerStartRestartGroup.startReplaceGroup(1913386186);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1913691040);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z117 = z8;
                    boolean z118 = z7;
                    FlingBehavior flingBehavior15 = flingBehavior5;
                    Modifier modifierScrollingContainer10 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda10, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState10, orientation, z118, z117, composerStartRestartGroup, (i21111 & 458752) | ((i21111 << 6) & 7168) | ((i21111 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z118, z117, flingBehavior15, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                    flingBehavior2 = flingBehavior15;
                    LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda10, modifierScrollingContainer10, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE10, composerStartRestartGroup, 0, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    composer2 = composerStartRestartGroup;
                    modifier3 = modifier4;
                    z5 = z118;
                    paddingValues2 = paddingValues13;
                    f3 = f115;
                    f4 = f114;
                    z6 = z117;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    z5 = z2;
                    f3 = f;
                    composer2 = composerStartRestartGroup;
                    z6 = z3;
                    modifier3 = modifier2;
                    f4 = f2;
                }
                flingBehavior3 = flingBehavior2;
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                            invoke(composer3, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i21112) {
                            LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= RBBIDataWrapper.FORMAT_VERSION;
            i12 = i3 & 512;
            if (i12 != 0) {
                if ((i & 805306368) == 0) {
                    if (composerStartRestartGroup.changed(f)) {
                        i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                    } else {
                        i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                    }
                    i4 |= i13;
                }
                i14 = i3 & 1024;
                if (i14 != 0) {
                    i15 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(f2)) {
                        i16 = 4;
                    } else {
                        i16 = 2;
                    }
                    i15 = i2 | i16;
                } else {
                    i15 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i15 |= 48;
                } else if ((i2 & 48) == 0) {
                    if (composerStartRestartGroup.changedInstance(function1)) {
                        i17 = 32;
                    } else {
                        i17 = 16;
                    }
                    i15 |= i17;
                }
                i18 = i15;
                if ((i4 & 306783379) == 306783378) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                    if ((i & 1) != 0) {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    } else {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                    }
                    i19 = i4 & 14;
                    Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda11 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext11 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume11 = composerStartRestartGroup.consume(localGraphicsContext11);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i21112 = i4 >> 6;
                    int i21113 = i4 >> 12;
                    int i21114 = i4;
                    float f116 = fM6822constructorimpl2;
                    Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE11 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda11, paddingValues3, z8, orientation, f5, f116, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume11, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i21112 & 7168) | (i21112 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i21113 & 458752) | ((i18 << 18) & 3670016));
                    PaddingValues paddingValues14 = paddingValues3;
                    float f117 = f5;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState11 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i21113 & 112) | i19);
                    if (z7) {
                        composerStartRestartGroup.startReplaceGroup(1913386186);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1913691040);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z119 = z8;
                    boolean z1110 = z7;
                    FlingBehavior flingBehavior16 = flingBehavior5;
                    Modifier modifierScrollingContainer11 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda11, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState11, orientation, z1110, z119, composerStartRestartGroup, (i21114 & 458752) | ((i21114 << 6) & 7168) | ((i21114 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z1110, z119, flingBehavior16, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                    flingBehavior2 = flingBehavior16;
                    LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda11, modifierScrollingContainer11, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE11, composerStartRestartGroup, 0, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    composer2 = composerStartRestartGroup;
                    modifier3 = modifier4;
                    z5 = z1110;
                    paddingValues2 = paddingValues14;
                    f3 = f117;
                    f4 = f116;
                    z6 = z119;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    z5 = z2;
                    f3 = f;
                    composer2 = composerStartRestartGroup;
                    z6 = z3;
                    modifier3 = modifier2;
                    f4 = f2;
                }
                flingBehavior3 = flingBehavior2;
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                            invoke(composer3, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i21115) {
                            LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 805306368;
            i14 = i3 & 1024;
            if (i14 != 0) {
                i15 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(f2)) {
                    i16 = 4;
                } else {
                    i16 = 2;
                }
                i15 = i2 | i16;
            } else {
                i15 = i2;
            }
            if ((i3 & 2048) != 0) {
                i15 |= 48;
            } else if ((i2 & 48) == 0) {
                if (composerStartRestartGroup.changedInstance(function1)) {
                    i17 = 32;
                } else {
                    i17 = 16;
                }
                i15 |= i17;
            }
            i18 = i15;
            if ((i4 & 306783379) == 306783378) {
                z4 = true;
            } else {
                z4 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                if ((i & 1) != 0) {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                } else {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                }
                i19 = i4 & 14;
                Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda12 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext12 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume12 = composerStartRestartGroup.consume(localGraphicsContext12);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i21115 = i4 >> 6;
                int i21116 = i4 >> 12;
                int i21117 = i4;
                float f118 = fM6822constructorimpl2;
                Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE12 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda12, paddingValues3, z8, orientation, f5, f118, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume12, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i21115 & 7168) | (i21115 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i21116 & 458752) | ((i18 << 18) & 3670016));
                PaddingValues paddingValues15 = paddingValues3;
                float f119 = f5;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState12 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i21116 & 112) | i19);
                if (z7) {
                    composerStartRestartGroup.startReplaceGroup(1913386186);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1913691040);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z1111 = z8;
                boolean z1112 = z7;
                FlingBehavior flingBehavior17 = flingBehavior5;
                Modifier modifierScrollingContainer12 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda12, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState12, orientation, z1112, z1111, composerStartRestartGroup, (i21117 & 458752) | ((i21117 << 6) & 7168) | ((i21117 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z1112, z1111, flingBehavior17, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                flingBehavior2 = flingBehavior17;
                LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda12, modifierScrollingContainer12, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE12, composerStartRestartGroup, 0, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                composer2 = composerStartRestartGroup;
                modifier3 = modifier4;
                z5 = z1112;
                paddingValues2 = paddingValues15;
                f3 = f119;
                f4 = f118;
                z6 = z1111;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                z5 = z2;
                f3 = f;
                composer2 = composerStartRestartGroup;
                z6 = z3;
                modifier3 = modifier2;
                f4 = f2;
            }
            flingBehavior3 = flingBehavior2;
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                        invoke(composer3, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer3, int i21118) {
                        LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= 24576;
        paddingValues2 = paddingValues;
        i7 = i3 & 32;
        if (i7 != 0) {
            i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            z3 = z;
        } else {
            z3 = z;
            if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(z3)) {
                    i8 = 131072;
                } else {
                    i8 = 65536;
                }
                i4 |= i8;
            }
        }
        if ((i & 1572864) == 0) {
            flingBehavior2 = flingBehavior;
            if ((i3 & 64) == 0) {
                i20 = 524288;
            } else {
                i20 = 524288;
            }
            i4 |= i20;
        } else {
            flingBehavior2 = flingBehavior;
        }
        i9 = i3 & 128;
        if (i9 != 0) {
            i4 |= 12582912;
        } else if ((i & 12582912) == 0) {
            if (composerStartRestartGroup.changed(z2)) {
                i10 = 8388608;
            } else {
                i10 = 4194304;
            }
            i4 |= i10;
        }
        if ((i3 & 256) != 0) {
            if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changed(overscrollEffect)) {
                    i11 = 67108864;
                } else {
                    i11 = 33554432;
                }
                i4 |= i11;
            }
            i12 = i3 & 512;
            if (i12 != 0) {
                if ((i & 805306368) == 0) {
                    if (composerStartRestartGroup.changed(f)) {
                        i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                    } else {
                        i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                    }
                    i4 |= i13;
                }
                i14 = i3 & 1024;
                if (i14 != 0) {
                    i15 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(f2)) {
                        i16 = 4;
                    } else {
                        i16 = 2;
                    }
                    i15 = i2 | i16;
                } else {
                    i15 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i15 |= 48;
                } else if ((i2 & 48) == 0) {
                    if (composerStartRestartGroup.changedInstance(function1)) {
                        i17 = 32;
                    } else {
                        i17 = 16;
                    }
                    i15 |= i17;
                }
                i18 = i15;
                if ((i4 & 306783379) == 306783378) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                    if ((i & 1) != 0) {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    } else {
                        if (i21 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i5 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i7 != 0) {
                            z3 = false;
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i4 &= -3670017;
                        } else {
                            flingBehavior4 = flingBehavior2;
                        }
                        if (i9 == 0) {
                        }
                        if (i12 != 0) {
                            fM6822constructorimpl = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl = f;
                        }
                        if (i14 != 0) {
                            fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                        } else {
                            fM6822constructorimpl2 = f2;
                        }
                        modifier4 = companion;
                        paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                        flingBehavior5 = flingBehavior4;
                        z8 = z3;
                        f5 = fM6822constructorimpl;
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                    }
                    i19 = i4 & 14;
                    Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda13 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext13 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume13 = composerStartRestartGroup.consume(localGraphicsContext13);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i21118 = i4 >> 6;
                    int i21119 = i4 >> 12;
                    int i211110 = i4;
                    float f1110 = fM6822constructorimpl2;
                    Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE13 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda13, paddingValues3, z8, orientation, f5, f1110, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume13, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i21118 & 7168) | (i21118 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i21119 & 458752) | ((i18 << 18) & 3670016));
                    PaddingValues paddingValues16 = paddingValues3;
                    float f1111 = f5;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState13 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i21119 & 112) | i19);
                    if (z7) {
                        composerStartRestartGroup.startReplaceGroup(1913386186);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1913691040);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z1113 = z8;
                    boolean z1114 = z7;
                    FlingBehavior flingBehavior18 = flingBehavior5;
                    Modifier modifierScrollingContainer13 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda13, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState13, orientation, z1114, z1113, composerStartRestartGroup, (i211110 & 458752) | ((i211110 << 6) & 7168) | ((i211110 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z1114, z1113, flingBehavior18, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                    flingBehavior2 = flingBehavior18;
                    LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda13, modifierScrollingContainer13, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE13, composerStartRestartGroup, 0, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    composer2 = composerStartRestartGroup;
                    modifier3 = modifier4;
                    z5 = z1114;
                    paddingValues2 = paddingValues16;
                    f3 = f1111;
                    f4 = f1110;
                    z6 = z1113;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    z5 = z2;
                    f3 = f;
                    composer2 = composerStartRestartGroup;
                    z6 = z3;
                    modifier3 = modifier2;
                    f4 = f2;
                }
                flingBehavior3 = flingBehavior2;
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                            invoke(composer3, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i211111) {
                            LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 805306368;
            i14 = i3 & 1024;
            if (i14 != 0) {
                i15 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(f2)) {
                    i16 = 4;
                } else {
                    i16 = 2;
                }
                i15 = i2 | i16;
            } else {
                i15 = i2;
            }
            if ((i3 & 2048) != 0) {
                i15 |= 48;
            } else if ((i2 & 48) == 0) {
                if (composerStartRestartGroup.changedInstance(function1)) {
                    i17 = 32;
                } else {
                    i17 = 16;
                }
                i15 |= i17;
            }
            i18 = i15;
            if ((i4 & 306783379) == 306783378) {
                z4 = true;
            } else {
                z4 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                if ((i & 1) != 0) {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                } else {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                }
                i19 = i4 & 14;
                Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda14 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext14 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume14 = composerStartRestartGroup.consume(localGraphicsContext14);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i211111 = i4 >> 6;
                int i211112 = i4 >> 12;
                int i211113 = i4;
                float f1112 = fM6822constructorimpl2;
                Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE14 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda14, paddingValues3, z8, orientation, f5, f1112, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume14, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i211111 & 7168) | (i211111 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i211112 & 458752) | ((i18 << 18) & 3670016));
                PaddingValues paddingValues17 = paddingValues3;
                float f1113 = f5;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState14 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i211112 & 112) | i19);
                if (z7) {
                    composerStartRestartGroup.startReplaceGroup(1913386186);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1913691040);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z1115 = z8;
                boolean z1116 = z7;
                FlingBehavior flingBehavior19 = flingBehavior5;
                Modifier modifierScrollingContainer14 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda14, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState14, orientation, z1116, z1115, composerStartRestartGroup, (i211113 & 458752) | ((i211113 << 6) & 7168) | ((i211113 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z1116, z1115, flingBehavior19, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                flingBehavior2 = flingBehavior19;
                LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda14, modifierScrollingContainer14, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE14, composerStartRestartGroup, 0, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                composer2 = composerStartRestartGroup;
                modifier3 = modifier4;
                z5 = z1116;
                paddingValues2 = paddingValues17;
                f3 = f1113;
                f4 = f1112;
                z6 = z1115;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                z5 = z2;
                f3 = f;
                composer2 = composerStartRestartGroup;
                z6 = z3;
                modifier3 = modifier2;
                f4 = f2;
            }
            flingBehavior3 = flingBehavior2;
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                        invoke(composer3, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer3, int i211114) {
                        LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= RBBIDataWrapper.FORMAT_VERSION;
        i12 = i3 & 512;
        if (i12 != 0) {
            if ((i & 805306368) == 0) {
                if (composerStartRestartGroup.changed(f)) {
                    i13 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                } else {
                    i13 = SQLiteDatabase.CREATE_IF_NECESSARY;
                }
                i4 |= i13;
            }
            i14 = i3 & 1024;
            if (i14 != 0) {
                i15 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(f2)) {
                    i16 = 4;
                } else {
                    i16 = 2;
                }
                i15 = i2 | i16;
            } else {
                i15 = i2;
            }
            if ((i3 & 2048) != 0) {
                i15 |= 48;
            } else if ((i2 & 48) == 0) {
                if (composerStartRestartGroup.changedInstance(function1)) {
                    i17 = 32;
                } else {
                    i17 = 16;
                }
                i15 |= i17;
            }
            i18 = i15;
            if ((i4 & 306783379) == 306783378) {
                z4 = true;
            } else {
                z4 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
                if ((i & 1) != 0) {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                } else {
                    if (i21 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i5 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i7 != 0) {
                        z3 = false;
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i4 &= -3670017;
                    } else {
                        flingBehavior4 = flingBehavior2;
                    }
                    if (i9 == 0) {
                    }
                    if (i12 != 0) {
                        fM6822constructorimpl = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl = f;
                    }
                    if (i14 != 0) {
                        fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                    } else {
                        fM6822constructorimpl2 = f2;
                    }
                    modifier4 = companion;
                    paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                    flingBehavior5 = flingBehavior4;
                    z8 = z3;
                    f5 = fM6822constructorimpl;
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
                }
                i19 = i4 & 14;
                Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda15 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext15 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume15 = composerStartRestartGroup.consume(localGraphicsContext15);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i211114 = i4 >> 6;
                int i211115 = i4 >> 12;
                int i211116 = i4;
                float f1114 = fM6822constructorimpl2;
                Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE15 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda15, paddingValues3, z8, orientation, f5, f1114, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume15, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i211114 & 7168) | (i211114 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i211115 & 458752) | ((i18 << 18) & 3670016));
                PaddingValues paddingValues18 = paddingValues3;
                float f1115 = f5;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState15 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i211115 & 112) | i19);
                if (z7) {
                    composerStartRestartGroup.startReplaceGroup(1913386186);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1913691040);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z1117 = z8;
                boolean z1118 = z7;
                FlingBehavior flingBehavior110 = flingBehavior5;
                Modifier modifierScrollingContainer15 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda15, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState15, orientation, z1118, z1117, composerStartRestartGroup, (i211116 & 458752) | ((i211116 << 6) & 7168) | ((i211116 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z1118, z1117, flingBehavior110, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
                flingBehavior2 = flingBehavior110;
                LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda15, modifierScrollingContainer15, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE15, composerStartRestartGroup, 0, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                composer2 = composerStartRestartGroup;
                modifier3 = modifier4;
                z5 = z1118;
                paddingValues2 = paddingValues18;
                f3 = f1115;
                f4 = f1114;
                z6 = z1117;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                z5 = z2;
                f3 = f;
                composer2 = composerStartRestartGroup;
                z6 = z3;
                modifier3 = modifier2;
                f4 = f2;
            }
            flingBehavior3 = flingBehavior2;
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                        invoke(composer3, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer3, int i211117) {
                        LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= 805306368;
        i14 = i3 & 1024;
        if (i14 != 0) {
            i15 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            if (composerStartRestartGroup.changed(f2)) {
                i16 = 4;
            } else {
                i16 = 2;
            }
            i15 = i2 | i16;
        } else {
            i15 = i2;
        }
        if ((i3 & 2048) != 0) {
            i15 |= 48;
        } else if ((i2 & 48) == 0) {
            if (composerStartRestartGroup.changedInstance(function1)) {
                i17 = 32;
            } else {
                i17 = 16;
            }
            i15 |= i17;
        }
        i18 = i15;
        if ((i4 & 306783379) == 306783378) {
            z4 = true;
        } else {
            z4 = true;
        }
        if (composerStartRestartGroup.shouldExecute(z4, i4 & 1)) {
            composerStartRestartGroup.startDefaults();
            ComposerKt.sourceInformation(composerStartRestartGroup, "51@2365L15");
            if ((i & 1) != 0) {
                if (i21 != 0) {
                    companion = Modifier.INSTANCE;
                } else {
                    companion = modifier2;
                }
                if (i5 != 0) {
                    paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                } else {
                    paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                }
                if (i7 != 0) {
                    z3 = false;
                }
                if ((i3 & 64) != 0) {
                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                    i4 &= -3670017;
                } else {
                    flingBehavior4 = flingBehavior2;
                }
                if (i9 == 0) {
                }
                if (i12 != 0) {
                    fM6822constructorimpl = Dp.m6822constructorimpl(0);
                } else {
                    fM6822constructorimpl = f;
                }
                if (i14 != 0) {
                    fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                } else {
                    fM6822constructorimpl2 = f2;
                }
                modifier4 = companion;
                paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                flingBehavior5 = flingBehavior4;
                z8 = z3;
                f5 = fM6822constructorimpl;
            } else {
                if (i21 != 0) {
                    companion = Modifier.INSTANCE;
                } else {
                    companion = modifier2;
                }
                if (i5 != 0) {
                    paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                } else {
                    paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                }
                if (i7 != 0) {
                    z3 = false;
                }
                if ((i3 & 64) != 0) {
                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                    i4 &= -3670017;
                } else {
                    flingBehavior4 = flingBehavior2;
                }
                if (i9 == 0) {
                }
                if (i12 != 0) {
                    fM6822constructorimpl = Dp.m6822constructorimpl(0);
                } else {
                    fM6822constructorimpl = f;
                }
                if (i14 != 0) {
                    fM6822constructorimpl2 = Dp.m6822constructorimpl(0);
                } else {
                    fM6822constructorimpl2 = f2;
                }
                modifier4 = companion;
                paddingValues3 = paddingValuesM756PaddingValues0680j_4;
                flingBehavior5 = flingBehavior4;
                z8 = z3;
                f5 = fM6822constructorimpl;
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1904835166, i4, i18, "androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGrid (LazyStaggeredGrid.kt:62)");
            }
            i19 = i4 & 14;
            Function0<LazyStaggeredGridItemProvider> function0RememberStaggeredGridItemProviderLambda16 = LazyStaggeredGridItemProviderKt.rememberStaggeredGridItemProviderLambda(lazyStaggeredGridState, function1, composerStartRestartGroup, (i18 & 112) | i19);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ProvidableCompositionLocal<GraphicsContext> localGraphicsContext16 = CompositionLocalsKt.getLocalGraphicsContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume16 = composerStartRestartGroup.consume(localGraphicsContext16);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            int i211117 = i4 >> 6;
            int i211118 = i4 >> 12;
            int i211119 = i4;
            float f1116 = fM6822constructorimpl2;
            Function2<LazyLayoutMeasureScope, Constraints, LazyStaggeredGridMeasureResult> function2M990rememberStaggeredGridMeasurePolicyqKj4JfE16 = LazyStaggeredGridMeasurePolicyKt.m990rememberStaggeredGridMeasurePolicyqKj4JfE(lazyStaggeredGridState, function0RememberStaggeredGridItemProviderLambda16, paddingValues3, z8, orientation, f5, f1116, (CoroutineScope) objRememberedValue, lazyGridStaggeredGridSlotsProvider, (GraphicsContext) objConsume16, composerStartRestartGroup, ((i4 << 18) & 234881024) | (i211117 & 7168) | (i211117 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | i19 | ((i4 << 9) & 57344) | (i211118 & 458752) | ((i18 << 18) & 3670016));
            PaddingValues paddingValues19 = paddingValues3;
            float f1117 = f5;
            LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState16 = LazyStaggeredGridSemanticsKt.rememberLazyStaggeredGridSemanticState(lazyStaggeredGridState, z8, composerStartRestartGroup, (i211118 & 112) | i19);
            if (z7) {
                composerStartRestartGroup.startReplaceGroup(1913386186);
                ComposerKt.sourceInformation(composerStartRestartGroup, "84@3602L57");
                companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyStaggeredGridBeyondBoundsModifierKt.rememberLazyStaggeredGridBeyondBoundsState(lazyStaggeredGridState, composerStartRestartGroup, i19), lazyStaggeredGridState.getBeyondBoundsInfo(), z8, orientation);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(1913691040);
                composerStartRestartGroup.endReplaceGroup();
                companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
            }
            boolean z1119 = z8;
            boolean z11110 = z7;
            FlingBehavior flingBehavior111 = flingBehavior5;
            Modifier modifierScrollingContainer16 = ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyStaggeredGridState.getRemeasurementModifier()).then(lazyStaggeredGridState.getAwaitLayoutModifier()), function0RememberStaggeredGridItemProviderLambda16, lazyLayoutSemanticStateRememberLazyStaggeredGridSemanticState16, orientation, z11110, z1119, composerStartRestartGroup, (i211119 & 458752) | ((i211119 << 6) & 7168) | ((i211119 >> 9) & 57344)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyStaggeredGridState.getItemAnimator$foundation_release().getModifier()), lazyStaggeredGridState, orientation, z11110, z1119, flingBehavior111, lazyStaggeredGridState.getMutableInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null);
            flingBehavior2 = flingBehavior111;
            LazyLayoutKt.LazyLayout(function0RememberStaggeredGridItemProviderLambda16, modifierScrollingContainer16, lazyStaggeredGridState.getPrefetchState(), function2M990rememberStaggeredGridMeasurePolicyqKj4JfE16, composerStartRestartGroup, 0, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            composer2 = composerStartRestartGroup;
            modifier3 = modifier4;
            z5 = z11110;
            paddingValues2 = paddingValues19;
            f3 = f1117;
            f4 = f1116;
            z6 = z1119;
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            z5 = z2;
            f3 = f;
            composer2 = composerStartRestartGroup;
            z6 = z3;
            modifier3 = modifier2;
            f4 = f2;
        }
        flingBehavior3 = flingBehavior2;
        scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.staggeredgrid.LazyStaggeredGridKt$LazyStaggeredGrid$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                    invoke(composer3, num.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer3, int i2111110) {
                    LazyStaggeredGridKt.m979LazyStaggeredGridw41Enmo(lazyStaggeredGridState, orientation, lazyGridStaggeredGridSlotsProvider, modifier3, paddingValues2, z6, flingBehavior3, z5, overscrollEffect, f3, f4, function1, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                }
            });
        }
    }
}
