package androidx.compose.foundation.layout;

import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.layout.MeasureResult;
import androidx.compose.ui.layout.SubcomposeLayoutKt;
import androidx.compose.ui.layout.SubcomposeMeasureScope;
import androidx.compose.ui.unit.Constraints;
import androidx.mediarouter.media.MediaRouterJellybean;
import androidx.profileinstaller.ProfileVerifier;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.ibm.icu.impl.RBBIDataWrapper;
import com.ibm.icu.impl.UCharacterProperty;
import com.ibm.icu.impl.coll.CollationFastLatin;
import java.util.ArrayList;
import java.util.List;
import kotlin.Deprecated;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;

/* JADX INFO: compiled from: ContextualFlowLayout.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0084\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\u008e\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u000f21\u0010\u0010\u001a-\u0012\u0004\u0012\u00020\u0012\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016¢\u0006\u0002\b\u0017H\u0007¢\u0006\u0002\u0010\u0018\u001a\u008e\u0001\u0010\u0019\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u001d21\u0010\u0010\u001a-\u0012\u0004\u0012\u00020\u001e\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016¢\u0006\u0002\b\u0017H\u0007¢\u0006\u0002\u0010\u001f\u001a\u00ad\u0001\u0010 \u001a\u0014\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020#0\u00112\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010$\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010\u0002\u001a\u00020\u00032\u0017\u0010'\u001a\u0013\u0012\u000f\u0012\r\u0012\u0004\u0012\u00020\u00010)¢\u0006\u0002\b\u00160(2;\u0010*\u001a7\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110+¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(,\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016H\u0001¢\u0006\u0002\u0010-\u001a\u00ad\u0001\u0010.\u001a\u0014\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020#0\u00112\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010\u0002\u001a\u00020\u00032\u0017\u0010'\u001a\u0013\u0012\u000f\u0012\r\u0012\u0004\u0012\u00020\u00010)¢\u0006\u0002\b\u00160(2;\u0010*\u001a7\u0012\u0013\u0012\u00110\u0003¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110+¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(,\u0012\u0004\u0012\u00020\u00010\u0011¢\u0006\u0002\b\u0016H\u0001¢\u0006\u0002\u0010/¨\u00060"}, d2 = {"ContextualFlowColumn", "", "itemCount", "", "modifier", "Landroidx/compose/ui/Modifier;", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "itemHorizontalAlignment", "Landroidx/compose/ui/Alignment$Horizontal;", "maxItemsInEachColumn", "maxLines", "overflow", "Landroidx/compose/foundation/layout/ContextualFlowColumnOverflow;", "content", "Lkotlin/Function2;", "Landroidx/compose/foundation/layout/ContextualFlowColumnScope;", "Lkotlin/ParameterName;", "name", FirebaseAnalytics.Param.INDEX, "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "(ILandroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Horizontal;IILandroidx/compose/foundation/layout/ContextualFlowColumnOverflow;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;II)V", "ContextualFlowRow", "itemVerticalAlignment", "Landroidx/compose/ui/Alignment$Vertical;", "maxItemsInEachRow", "Landroidx/compose/foundation/layout/ContextualFlowRowOverflow;", "Landroidx/compose/foundation/layout/ContextualFlowRowScope;", "(ILandroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Vertical;IILandroidx/compose/foundation/layout/ContextualFlowRowOverflow;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;II)V", "contextualColumnMeasureHelper", "Landroidx/compose/ui/layout/SubcomposeMeasureScope;", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/layout/MeasureResult;", "maxItemsInMainAxis", "overflowState", "Landroidx/compose/foundation/layout/FlowLayoutOverflowState;", "overflowComposables", "", "Lkotlin/Function0;", "getComposable", "Landroidx/compose/foundation/layout/FlowLineInfo;", "info", "(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Horizontal;IILandroidx/compose/foundation/layout/FlowLayoutOverflowState;ILjava/util/List;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function2;", "contextualRowMeasurementHelper", "(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Vertical;IILandroidx/compose/foundation/layout/FlowLayoutOverflowState;ILjava/util/List;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function2;", "foundation-layout_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class ContextualFlowLayoutKt {
    /* JADX WARN: Code duplicated, block: B:100:0x0125  */
    /* JADX WARN: Code duplicated, block: B:103:0x012e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:104:0x0130  */
    /* JADX WARN: Code duplicated, block: B:106:0x0137  */
    /* JADX WARN: Code duplicated, block: B:107:0x013f  */
    /* JADX WARN: Code duplicated, block: B:109:0x0142  */
    /* JADX WARN: Code duplicated, block: B:110:0x014e  */
    /* JADX WARN: Code duplicated, block: B:112:0x0153  */
    /* JADX WARN: Code duplicated, block: B:115:0x015f  */
    /* JADX WARN: Code duplicated, block: B:116:0x0161  */
    /* JADX WARN: Code duplicated, block: B:118:0x0165  */
    /* JADX WARN: Code duplicated, block: B:119:0x0168  */
    /* JADX WARN: Code duplicated, block: B:122:0x016f  */
    /* JADX WARN: Code duplicated, block: B:123:0x0176  */
    /* JADX WARN: Code duplicated, block: B:126:0x017e  */
    /* JADX WARN: Code duplicated, block: B:129:0x0193  */
    /* JADX WARN: Code duplicated, block: B:130:0x0195  */
    /* JADX WARN: Code duplicated, block: B:133:0x019c  */
    /* JADX WARN: Code duplicated, block: B:135:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:138:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:139:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:142:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:144:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:147:0x0225  */
    /* JADX WARN: Code duplicated, block: B:149:0x022f  */
    /* JADX WARN: Code duplicated, block: B:152:0x0243  */
    /* JADX WARN: Code duplicated, block: B:154:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x0055  */
    /* JADX WARN: Code duplicated, block: B:29:0x0059  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:32:0x0064  */
    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    /* JADX WARN: Code duplicated, block: B:38:0x0071  */
    /* JADX WARN: Code duplicated, block: B:40:0x0075  */
    /* JADX WARN: Code duplicated, block: B:42:0x007d  */
    /* JADX WARN: Code duplicated, block: B:43:0x0080  */
    /* JADX WARN: Code duplicated, block: B:48:0x008a  */
    /* JADX WARN: Code duplicated, block: B:49:0x008d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0091  */
    /* JADX WARN: Code duplicated, block: B:53:0x0099  */
    /* JADX WARN: Code duplicated, block: B:54:0x009c  */
    /* JADX WARN: Code duplicated, block: B:59:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:60:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:62:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:64:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:65:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:69:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:70:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:72:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:75:0x00da  */
    /* JADX WARN: Code duplicated, block: B:79:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:80:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:82:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:84:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:85:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:89:0x0104  */
    /* JADX WARN: Code duplicated, block: B:90:0x0107  */
    /* JADX WARN: Code duplicated, block: B:92:0x010b  */
    /* JADX WARN: Code duplicated, block: B:94:0x0111  */
    /* JADX WARN: Code duplicated, block: B:95:0x0114  */
    /* JADX WARN: Code duplicated, block: B:99:0x0123  */
    @Deprecated(message = "ContextualFlowLayouts are no longer maintained")
    public static final void ContextualFlowRow(final int i, Modifier modifier, Arrangement.Horizontal horizontal, Arrangement.Vertical vertical, Alignment.Vertical vertical2, int i2, int i3, ContextualFlowRowOverflow contextualFlowRowOverflow, final Function4<? super ContextualFlowRowScope, ? super Integer, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        Arrangement.Horizontal horizontal2;
        int i8;
        int i9;
        int i10;
        int i11;
        Alignment.Vertical top;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        boolean z;
        final Arrangement.Vertical vertical3;
        final int i20;
        final ContextualFlowRowOverflow contextualFlowRowOverflow2;
        final Arrangement.Horizontal horizontal3;
        final int i21;
        final Modifier modifier3;
        final Alignment.Vertical vertical4;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Arrangement.Horizontal start;
        int i22;
        Arrangement.Vertical top2;
        int i23;
        int i24;
        ContextualFlowRowOverflow clip;
        int i25;
        boolean z2;
        Object objRememberedValue;
        FlowLayoutOverflowState flowLayoutOverflowState;
        boolean z3;
        Object objRememberedValue2;
        Object obj;
        Composer composerStartRestartGroup = composer.startRestartGroup(253921631);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(ContextualFlowRow)P(2,6,1,8,3,4,5,7)80@3819L53,82@3926L209,97@4433L335,88@4168L600,107@4773L68:ContextualFlowLayout.kt#2w3rfo");
        if ((i5 & 1) != 0) {
            i6 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i6 = (composerStartRestartGroup.changed(i) ? 4 : 2) | i4;
        } else {
            i6 = i4;
        }
        int i26 = i5 & 2;
        if (i26 == 0) {
            if ((i4 & 48) == 0) {
                modifier2 = modifier;
                i6 |= composerStartRestartGroup.changed(modifier2) ? 32 : 16;
            }
            i7 = i5 & 4;
            if (i7 != 0) {
                if ((i4 & CollationFastLatin.LATIN_LIMIT) == 0) {
                    horizontal2 = horizontal;
                    if (composerStartRestartGroup.changed(horizontal2)) {
                        i8 = 256;
                    } else {
                        i8 = 128;
                    }
                    i6 |= i8;
                }
                i9 = i5 & 8;
                if (i9 != 0) {
                    if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                        if (composerStartRestartGroup.changed(vertical)) {
                            i10 = 2048;
                        } else {
                            i10 = 1024;
                        }
                        i6 |= i10;
                    }
                    i11 = i5 & 16;
                    if (i11 != 0) {
                        if ((i4 & 24576) == 0) {
                            top = vertical2;
                            if (composerStartRestartGroup.changed(top)) {
                                i12 = 16384;
                            } else {
                                i12 = 8192;
                            }
                            i6 |= i12;
                        }
                        i13 = i5 & 32;
                        if (i13 != 0) {
                            i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                        } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                            if (composerStartRestartGroup.changed(i2)) {
                                i14 = 131072;
                            } else {
                                i14 = 65536;
                            }
                            i6 |= i14;
                        }
                        i15 = i5 & 64;
                        if (i15 != 0) {
                            i6 |= 1572864;
                        } else if ((i4 & 1572864) == 0) {
                            if (composerStartRestartGroup.changed(i3)) {
                                i16 = 1048576;
                            } else {
                                i16 = 524288;
                            }
                            i6 |= i16;
                        }
                        i17 = i5 & 128;
                        if (i17 != 0) {
                            i6 |= 12582912;
                        } else if ((i4 & 12582912) == 0) {
                            if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                                i18 = 8388608;
                            } else {
                                i18 = 4194304;
                            }
                            i6 |= i18;
                        }
                        if ((i5 & 256) != 0) {
                            i6 |= RBBIDataWrapper.FORMAT_VERSION;
                        } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                            if (composerStartRestartGroup.changedInstance(function4)) {
                                i19 = 67108864;
                            } else {
                                i19 = 33554432;
                            }
                            i6 |= i19;
                        }
                        if ((38347923 & i6) != 38347922) {
                            z = true;
                        } else {
                            z = false;
                        }
                        if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                            if (i26 != 0) {
                                modifier2 = Modifier.INSTANCE;
                            }
                            if (i7 != 0) {
                                start = Arrangement.INSTANCE.getStart();
                            } else {
                                start = horizontal2;
                            }
                            if (i9 != 0) {
                                top2 = Arrangement.INSTANCE.getTop();
                                i22 = i11;
                            } else {
                                i22 = i11;
                                top2 = vertical;
                            }
                            if (i22 != 0) {
                                top = Alignment.INSTANCE.getTop();
                            }
                            if (i13 != 0) {
                                i23 = Integer.MAX_VALUE;
                            } else {
                                i23 = i2;
                            }
                            if (i15 != 0) {
                                i24 = Integer.MAX_VALUE;
                            } else {
                                i24 = i3;
                            }
                            if (i17 != 0) {
                                clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                            } else {
                                clip = contextualFlowRowOverflow;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                            }
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                            i25 = 29360128 & i6;
                            if (i25 == 8388608) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                            if (!z2 || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                                objRememberedValue = clip.createOverflowState$foundation_layout_release();
                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                            }
                            flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                            if (i25 == 8388608) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                            if (!z3) {
                                ArrayList arrayList = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList);
                                composerStartRestartGroup.updateRememberedValue(arrayList);
                                obj = arrayList;
                            } else {
                                obj = objRememberedValue2;
                                if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                    ArrayList arrayList2 = new ArrayList();
                                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList2);
                                    composerStartRestartGroup.updateRememberedValue(arrayList2);
                                    obj = arrayList2;
                                }
                            }
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            int i27 = i6 >> 6;
                            SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(4);
                                }

                                @Override // kotlin.jvm.functions.Function4
                                public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                    invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(int i28, FlowLineInfo flowLineInfo, Composer composer2, int i29) {
                                    ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-1599700159, i29, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                                    }
                                    function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i28), composer2, Integer.valueOf((i29 << 3) & 112));
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i27 & 57344) | (i27 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i27 & 112) | (i27 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i27 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            contextualFlowRowOverflow2 = clip;
                            horizontal3 = start;
                            vertical3 = top2;
                            i20 = i23;
                            i21 = i24;
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            vertical3 = vertical;
                            i20 = i2;
                            contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                            horizontal3 = horizontal2;
                            i21 = i3;
                        }
                        modifier3 = modifier2;
                        vertical4 = top;
                        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                                    ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                                }
                            });
                        }
                    }
                    i6 |= 24576;
                    top = vertical2;
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            start = Arrangement.INSTANCE.getStart();
                        } else {
                            start = horizontal2;
                        }
                        if (i9 != 0) {
                            top2 = Arrangement.INSTANCE.getTop();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            top2 = vertical;
                        }
                        if (i22 != 0) {
                            top = Alignment.INSTANCE.getTop();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowRowOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList3 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList3);
                            composerStartRestartGroup.updateRememberedValue(arrayList3);
                            obj = arrayList3;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList4 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList4);
                                composerStartRestartGroup.updateRememberedValue(arrayList4);
                                obj = arrayList4;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i28 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i29, FlowLineInfo flowLineInfo, Composer composer2, int i210) {
                                ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1599700159, i210, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                                }
                                function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i29), composer2, Integer.valueOf((i210 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i28 & 57344) | (i28 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i28 & 112) | (i28 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i28 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowRowOverflow2 = clip;
                        horizontal3 = start;
                        vertical3 = top2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        vertical3 = vertical;
                        i20 = i2;
                        contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                        horizontal3 = horizontal2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    vertical4 = top;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                                ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
                i11 = i5 & 16;
                if (i11 != 0) {
                    if ((i4 & 24576) == 0) {
                        top = vertical2;
                        if (composerStartRestartGroup.changed(top)) {
                            i12 = 16384;
                        } else {
                            i12 = 8192;
                        }
                        i6 |= i12;
                    }
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            start = Arrangement.INSTANCE.getStart();
                        } else {
                            start = horizontal2;
                        }
                        if (i9 != 0) {
                            top2 = Arrangement.INSTANCE.getTop();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            top2 = vertical;
                        }
                        if (i22 != 0) {
                            top = Alignment.INSTANCE.getTop();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowRowOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList5 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList5);
                            composerStartRestartGroup.updateRememberedValue(arrayList5);
                            obj = arrayList5;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList6 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList6);
                                composerStartRestartGroup.updateRememberedValue(arrayList6);
                                obj = arrayList6;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i29 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i210, FlowLineInfo flowLineInfo, Composer composer2, int i211) {
                                ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1599700159, i211, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                                }
                                function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i210), composer2, Integer.valueOf((i211 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i29 & 57344) | (i29 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i29 & 112) | (i29 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i29 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowRowOverflow2 = clip;
                        horizontal3 = start;
                        vertical3 = top2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        vertical3 = vertical;
                        i20 = i2;
                        contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                        horizontal3 = horizontal2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    vertical4 = top;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                                ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= 24576;
                top = vertical2;
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        start = Arrangement.INSTANCE.getStart();
                    } else {
                        start = horizontal2;
                    }
                    if (i9 != 0) {
                        top2 = Arrangement.INSTANCE.getTop();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        top2 = vertical;
                    }
                    if (i22 != 0) {
                        top = Alignment.INSTANCE.getTop();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowRowOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList7 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList7);
                        composerStartRestartGroup.updateRememberedValue(arrayList7);
                        obj = arrayList7;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList8 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList8);
                            composerStartRestartGroup.updateRememberedValue(arrayList8);
                            obj = arrayList8;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i210 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i211, FlowLineInfo flowLineInfo, Composer composer2, int i212) {
                            ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1599700159, i212, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                            }
                            function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i211), composer2, Integer.valueOf((i212 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i210 & 57344) | (i210 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i210 & 112) | (i210 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i210 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowRowOverflow2 = clip;
                    horizontal3 = start;
                    vertical3 = top2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    vertical3 = vertical;
                    i20 = i2;
                    contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                    horizontal3 = horizontal2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                vertical4 = top;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                            ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= CollationFastLatin.LATIN_LIMIT;
            horizontal2 = horizontal;
            i9 = i5 & 8;
            if (i9 != 0) {
                if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                    if (composerStartRestartGroup.changed(vertical)) {
                        i10 = 2048;
                    } else {
                        i10 = 1024;
                    }
                    i6 |= i10;
                }
                i11 = i5 & 16;
                if (i11 != 0) {
                    if ((i4 & 24576) == 0) {
                        top = vertical2;
                        if (composerStartRestartGroup.changed(top)) {
                            i12 = 16384;
                        } else {
                            i12 = 8192;
                        }
                        i6 |= i12;
                    }
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            start = Arrangement.INSTANCE.getStart();
                        } else {
                            start = horizontal2;
                        }
                        if (i9 != 0) {
                            top2 = Arrangement.INSTANCE.getTop();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            top2 = vertical;
                        }
                        if (i22 != 0) {
                            top = Alignment.INSTANCE.getTop();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowRowOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList9 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList9);
                            composerStartRestartGroup.updateRememberedValue(arrayList9);
                            obj = arrayList9;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList10 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList10);
                                composerStartRestartGroup.updateRememberedValue(arrayList10);
                                obj = arrayList10;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i211 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i212, FlowLineInfo flowLineInfo, Composer composer2, int i213) {
                                ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1599700159, i213, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                                }
                                function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i212), composer2, Integer.valueOf((i213 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i211 & 57344) | (i211 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i211 & 112) | (i211 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i211 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowRowOverflow2 = clip;
                        horizontal3 = start;
                        vertical3 = top2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        vertical3 = vertical;
                        i20 = i2;
                        contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                        horizontal3 = horizontal2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    vertical4 = top;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                                ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= 24576;
                top = vertical2;
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        start = Arrangement.INSTANCE.getStart();
                    } else {
                        start = horizontal2;
                    }
                    if (i9 != 0) {
                        top2 = Arrangement.INSTANCE.getTop();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        top2 = vertical;
                    }
                    if (i22 != 0) {
                        top = Alignment.INSTANCE.getTop();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowRowOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList11 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList11);
                        composerStartRestartGroup.updateRememberedValue(arrayList11);
                        obj = arrayList11;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList12 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList12);
                            composerStartRestartGroup.updateRememberedValue(arrayList12);
                            obj = arrayList12;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i212 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i213, FlowLineInfo flowLineInfo, Composer composer2, int i214) {
                            ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1599700159, i214, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                            }
                            function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i213), composer2, Integer.valueOf((i214 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i212 & 57344) | (i212 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i212 & 112) | (i212 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i212 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowRowOverflow2 = clip;
                    horizontal3 = start;
                    vertical3 = top2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    vertical3 = vertical;
                    i20 = i2;
                    contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                    horizontal3 = horizontal2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                vertical4 = top;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                            ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
            i11 = i5 & 16;
            if (i11 != 0) {
                if ((i4 & 24576) == 0) {
                    top = vertical2;
                    if (composerStartRestartGroup.changed(top)) {
                        i12 = 16384;
                    } else {
                        i12 = 8192;
                    }
                    i6 |= i12;
                }
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        start = Arrangement.INSTANCE.getStart();
                    } else {
                        start = horizontal2;
                    }
                    if (i9 != 0) {
                        top2 = Arrangement.INSTANCE.getTop();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        top2 = vertical;
                    }
                    if (i22 != 0) {
                        top = Alignment.INSTANCE.getTop();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowRowOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList13 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList13);
                        composerStartRestartGroup.updateRememberedValue(arrayList13);
                        obj = arrayList13;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList14 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList14);
                            composerStartRestartGroup.updateRememberedValue(arrayList14);
                            obj = arrayList14;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i213 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i214, FlowLineInfo flowLineInfo, Composer composer2, int i215) {
                            ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1599700159, i215, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                            }
                            function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i214), composer2, Integer.valueOf((i215 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i213 & 57344) | (i213 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i213 & 112) | (i213 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i213 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowRowOverflow2 = clip;
                    horizontal3 = start;
                    vertical3 = top2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    vertical3 = vertical;
                    i20 = i2;
                    contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                    horizontal3 = horizontal2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                vertical4 = top;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                            ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= 24576;
            top = vertical2;
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    start = Arrangement.INSTANCE.getStart();
                } else {
                    start = horizontal2;
                }
                if (i9 != 0) {
                    top2 = Arrangement.INSTANCE.getTop();
                    i22 = i11;
                } else {
                    i22 = i11;
                    top2 = vertical;
                }
                if (i22 != 0) {
                    top = Alignment.INSTANCE.getTop();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowRowOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList15 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList15);
                    composerStartRestartGroup.updateRememberedValue(arrayList15);
                    obj = arrayList15;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList16 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList16);
                        composerStartRestartGroup.updateRememberedValue(arrayList16);
                        obj = arrayList16;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i214 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i215, FlowLineInfo flowLineInfo, Composer composer2, int i216) {
                        ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1599700159, i216, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                        }
                        function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i215), composer2, Integer.valueOf((i216 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i214 & 57344) | (i214 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i214 & 112) | (i214 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i214 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowRowOverflow2 = clip;
                horizontal3 = start;
                vertical3 = top2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                vertical3 = vertical;
                i20 = i2;
                contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                horizontal3 = horizontal2;
                i21 = i3;
            }
            modifier3 = modifier2;
            vertical4 = top;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                        ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= 48;
        modifier2 = modifier;
        i7 = i5 & 4;
        if (i7 != 0) {
            if ((i4 & CollationFastLatin.LATIN_LIMIT) == 0) {
                horizontal2 = horizontal;
                if (composerStartRestartGroup.changed(horizontal2)) {
                    i8 = 256;
                } else {
                    i8 = 128;
                }
                i6 |= i8;
            }
            i9 = i5 & 8;
            if (i9 != 0) {
                if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                    if (composerStartRestartGroup.changed(vertical)) {
                        i10 = 2048;
                    } else {
                        i10 = 1024;
                    }
                    i6 |= i10;
                }
                i11 = i5 & 16;
                if (i11 != 0) {
                    if ((i4 & 24576) == 0) {
                        top = vertical2;
                        if (composerStartRestartGroup.changed(top)) {
                            i12 = 16384;
                        } else {
                            i12 = 8192;
                        }
                        i6 |= i12;
                    }
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            start = Arrangement.INSTANCE.getStart();
                        } else {
                            start = horizontal2;
                        }
                        if (i9 != 0) {
                            top2 = Arrangement.INSTANCE.getTop();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            top2 = vertical;
                        }
                        if (i22 != 0) {
                            top = Alignment.INSTANCE.getTop();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowRowOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList17 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList17);
                            composerStartRestartGroup.updateRememberedValue(arrayList17);
                            obj = arrayList17;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList18 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList18);
                                composerStartRestartGroup.updateRememberedValue(arrayList18);
                                obj = arrayList18;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i215 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i216, FlowLineInfo flowLineInfo, Composer composer2, int i217) {
                                ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1599700159, i217, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                                }
                                function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i216), composer2, Integer.valueOf((i217 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i215 & 57344) | (i215 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i215 & 112) | (i215 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i215 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowRowOverflow2 = clip;
                        horizontal3 = start;
                        vertical3 = top2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        vertical3 = vertical;
                        i20 = i2;
                        contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                        horizontal3 = horizontal2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    vertical4 = top;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                                ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= 24576;
                top = vertical2;
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        start = Arrangement.INSTANCE.getStart();
                    } else {
                        start = horizontal2;
                    }
                    if (i9 != 0) {
                        top2 = Arrangement.INSTANCE.getTop();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        top2 = vertical;
                    }
                    if (i22 != 0) {
                        top = Alignment.INSTANCE.getTop();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowRowOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList19 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList19);
                        composerStartRestartGroup.updateRememberedValue(arrayList19);
                        obj = arrayList19;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList110 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList110);
                            composerStartRestartGroup.updateRememberedValue(arrayList110);
                            obj = arrayList110;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i216 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i217, FlowLineInfo flowLineInfo, Composer composer2, int i218) {
                            ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1599700159, i218, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                            }
                            function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i217), composer2, Integer.valueOf((i218 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i216 & 57344) | (i216 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i216 & 112) | (i216 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i216 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowRowOverflow2 = clip;
                    horizontal3 = start;
                    vertical3 = top2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    vertical3 = vertical;
                    i20 = i2;
                    contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                    horizontal3 = horizontal2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                vertical4 = top;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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
                            ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
            i11 = i5 & 16;
            if (i11 != 0) {
                if ((i4 & 24576) == 0) {
                    top = vertical2;
                    if (composerStartRestartGroup.changed(top)) {
                        i12 = 16384;
                    } else {
                        i12 = 8192;
                    }
                    i6 |= i12;
                }
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        start = Arrangement.INSTANCE.getStart();
                    } else {
                        start = horizontal2;
                    }
                    if (i9 != 0) {
                        top2 = Arrangement.INSTANCE.getTop();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        top2 = vertical;
                    }
                    if (i22 != 0) {
                        top = Alignment.INSTANCE.getTop();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowRowOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList111 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList111);
                        composerStartRestartGroup.updateRememberedValue(arrayList111);
                        obj = arrayList111;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList112 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList112);
                            composerStartRestartGroup.updateRememberedValue(arrayList112);
                            obj = arrayList112;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i217 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i218, FlowLineInfo flowLineInfo, Composer composer2, int i219) {
                            ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1599700159, i219, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                            }
                            function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i218), composer2, Integer.valueOf((i219 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i217 & 57344) | (i217 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i217 & 112) | (i217 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i217 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowRowOverflow2 = clip;
                    horizontal3 = start;
                    vertical3 = top2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    vertical3 = vertical;
                    i20 = i2;
                    contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                    horizontal3 = horizontal2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                vertical4 = top;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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

                        public final void invoke(Composer composer2, int i218) {
                            ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= 24576;
            top = vertical2;
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    start = Arrangement.INSTANCE.getStart();
                } else {
                    start = horizontal2;
                }
                if (i9 != 0) {
                    top2 = Arrangement.INSTANCE.getTop();
                    i22 = i11;
                } else {
                    i22 = i11;
                    top2 = vertical;
                }
                if (i22 != 0) {
                    top = Alignment.INSTANCE.getTop();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowRowOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList113 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList113);
                    composerStartRestartGroup.updateRememberedValue(arrayList113);
                    obj = arrayList113;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList114 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList114);
                        composerStartRestartGroup.updateRememberedValue(arrayList114);
                        obj = arrayList114;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i218 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i219, FlowLineInfo flowLineInfo, Composer composer2, int i2110) {
                        ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1599700159, i2110, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                        }
                        function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i219), composer2, Integer.valueOf((i2110 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i218 & 57344) | (i218 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i218 & 112) | (i218 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i218 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowRowOverflow2 = clip;
                horizontal3 = start;
                vertical3 = top2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                vertical3 = vertical;
                i20 = i2;
                contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                horizontal3 = horizontal2;
                i21 = i3;
            }
            modifier3 = modifier2;
            vertical4 = top;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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

                    public final void invoke(Composer composer2, int i219) {
                        ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= CollationFastLatin.LATIN_LIMIT;
        horizontal2 = horizontal;
        i9 = i5 & 8;
        if (i9 != 0) {
            if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                if (composerStartRestartGroup.changed(vertical)) {
                    i10 = 2048;
                } else {
                    i10 = 1024;
                }
                i6 |= i10;
            }
            i11 = i5 & 16;
            if (i11 != 0) {
                if ((i4 & 24576) == 0) {
                    top = vertical2;
                    if (composerStartRestartGroup.changed(top)) {
                        i12 = 16384;
                    } else {
                        i12 = 8192;
                    }
                    i6 |= i12;
                }
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        start = Arrangement.INSTANCE.getStart();
                    } else {
                        start = horizontal2;
                    }
                    if (i9 != 0) {
                        top2 = Arrangement.INSTANCE.getTop();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        top2 = vertical;
                    }
                    if (i22 != 0) {
                        top = Alignment.INSTANCE.getTop();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowRowOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList115 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList115);
                        composerStartRestartGroup.updateRememberedValue(arrayList115);
                        obj = arrayList115;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList116 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList116);
                            composerStartRestartGroup.updateRememberedValue(arrayList116);
                            obj = arrayList116;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i219 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i2110, FlowLineInfo flowLineInfo, Composer composer2, int i2111) {
                            ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1599700159, i2111, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                            }
                            function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i2110), composer2, Integer.valueOf((i2111 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i219 & 57344) | (i219 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i219 & 112) | (i219 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i219 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowRowOverflow2 = clip;
                    horizontal3 = start;
                    vertical3 = top2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    vertical3 = vertical;
                    i20 = i2;
                    contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                    horizontal3 = horizontal2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                vertical4 = top;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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

                        public final void invoke(Composer composer2, int i2110) {
                            ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= 24576;
            top = vertical2;
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    start = Arrangement.INSTANCE.getStart();
                } else {
                    start = horizontal2;
                }
                if (i9 != 0) {
                    top2 = Arrangement.INSTANCE.getTop();
                    i22 = i11;
                } else {
                    i22 = i11;
                    top2 = vertical;
                }
                if (i22 != 0) {
                    top = Alignment.INSTANCE.getTop();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowRowOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList117 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList117);
                    composerStartRestartGroup.updateRememberedValue(arrayList117);
                    obj = arrayList117;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList118 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList118);
                        composerStartRestartGroup.updateRememberedValue(arrayList118);
                        obj = arrayList118;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i2110 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i2111, FlowLineInfo flowLineInfo, Composer composer2, int i2112) {
                        ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1599700159, i2112, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                        }
                        function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i2111), composer2, Integer.valueOf((i2112 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2110 & 57344) | (i2110 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i2110 & 112) | (i2110 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i2110 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowRowOverflow2 = clip;
                horizontal3 = start;
                vertical3 = top2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                vertical3 = vertical;
                i20 = i2;
                contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                horizontal3 = horizontal2;
                i21 = i3;
            }
            modifier3 = modifier2;
            vertical4 = top;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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

                    public final void invoke(Composer composer2, int i2111) {
                        ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
        i11 = i5 & 16;
        if (i11 != 0) {
            if ((i4 & 24576) == 0) {
                top = vertical2;
                if (composerStartRestartGroup.changed(top)) {
                    i12 = 16384;
                } else {
                    i12 = 8192;
                }
                i6 |= i12;
            }
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    start = Arrangement.INSTANCE.getStart();
                } else {
                    start = horizontal2;
                }
                if (i9 != 0) {
                    top2 = Arrangement.INSTANCE.getTop();
                    i22 = i11;
                } else {
                    i22 = i11;
                    top2 = vertical;
                }
                if (i22 != 0) {
                    top = Alignment.INSTANCE.getTop();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowRowOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowRowOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList119 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList119);
                    composerStartRestartGroup.updateRememberedValue(arrayList119);
                    obj = arrayList119;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList1110 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList1110);
                        composerStartRestartGroup.updateRememberedValue(arrayList1110);
                        obj = arrayList1110;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i2111 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i2112, FlowLineInfo flowLineInfo, Composer composer2, int i2113) {
                        ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1599700159, i2113, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                        }
                        function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i2112), composer2, Integer.valueOf((i2113 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2111 & 57344) | (i2111 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i2111 & 112) | (i2111 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i2111 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowRowOverflow2 = clip;
                horizontal3 = start;
                vertical3 = top2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                vertical3 = vertical;
                i20 = i2;
                contextualFlowRowOverflow2 = contextualFlowRowOverflow;
                horizontal3 = horizontal2;
                i21 = i3;
            }
            modifier3 = modifier2;
            vertical4 = top;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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

                    public final void invoke(Composer composer2, int i2112) {
                        ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= 24576;
        top = vertical2;
        i13 = i5 & 32;
        if (i13 != 0) {
            i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
        } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
            if (composerStartRestartGroup.changed(i2)) {
                i14 = 131072;
            } else {
                i14 = 65536;
            }
            i6 |= i14;
        }
        i15 = i5 & 64;
        if (i15 != 0) {
            i6 |= 1572864;
        } else if ((i4 & 1572864) == 0) {
            if (composerStartRestartGroup.changed(i3)) {
                i16 = 1048576;
            } else {
                i16 = 524288;
            }
            i6 |= i16;
        }
        i17 = i5 & 128;
        if (i17 != 0) {
            i6 |= 12582912;
        } else if ((i4 & 12582912) == 0) {
            if (composerStartRestartGroup.changed(contextualFlowRowOverflow)) {
                i18 = 8388608;
            } else {
                i18 = 4194304;
            }
            i6 |= i18;
        }
        if ((i5 & 256) != 0) {
            i6 |= RBBIDataWrapper.FORMAT_VERSION;
        } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
            if (composerStartRestartGroup.changedInstance(function4)) {
                i19 = 67108864;
            } else {
                i19 = 33554432;
            }
            i6 |= i19;
        }
        if ((38347923 & i6) != 38347922) {
            z = true;
        } else {
            z = false;
        }
        if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
            if (i26 != 0) {
                modifier2 = Modifier.INSTANCE;
            }
            if (i7 != 0) {
                start = Arrangement.INSTANCE.getStart();
            } else {
                start = horizontal2;
            }
            if (i9 != 0) {
                top2 = Arrangement.INSTANCE.getTop();
                i22 = i11;
            } else {
                i22 = i11;
                top2 = vertical;
            }
            if (i22 != 0) {
                top = Alignment.INSTANCE.getTop();
            }
            if (i13 != 0) {
                i23 = Integer.MAX_VALUE;
            } else {
                i23 = i2;
            }
            if (i15 != 0) {
                i24 = Integer.MAX_VALUE;
            } else {
                i24 = i3;
            }
            if (i17 != 0) {
                clip = ContextualFlowRowOverflow.INSTANCE.getClip();
            } else {
                clip = contextualFlowRowOverflow;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(253921631, i6, -1, "androidx.compose.foundation.layout.ContextualFlowRow (ContextualFlowLayout.kt:79)");
            }
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235066022, "CC(remember):ContextualFlowLayout.kt#9igjgp");
            i25 = 29360128 & i6;
            if (i25 == 8388608) {
                z2 = true;
            } else {
                z2 = false;
            }
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (!z2) {
                objRememberedValue = clip.createOverflowState$foundation_layout_release();
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            } else {
                objRememberedValue = clip.createOverflowState$foundation_layout_release();
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1235069602, "CC(remember):ContextualFlowLayout.kt#9igjgp");
            if (i25 == 8388608) {
                z3 = true;
            } else {
                z3 = false;
            }
            objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (!z3) {
                ArrayList arrayList1111 = new ArrayList();
                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList1111);
                composerStartRestartGroup.updateRememberedValue(arrayList1111);
                obj = arrayList1111;
            } else {
                obj = objRememberedValue2;
                if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                    ArrayList arrayList1112 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList1112);
                    composerStartRestartGroup.updateRememberedValue(arrayList1112);
                    obj = arrayList1112;
                }
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            int i2112 = i6 >> 6;
            SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualRowMeasurementHelper(start, top2, top, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(-1599700159, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowRow$measurePolicy$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(4);
                }

                @Override // kotlin.jvm.functions.Function4
                public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                    invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(int i2113, FlowLineInfo flowLineInfo, Composer composer2, int i2114) {
                    ComposerKt.sourceInformation(composer2, "C105@4744L14:ContextualFlowLayout.kt#2w3rfo");
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1599700159, i2114, -1, "androidx.compose.foundation.layout.ContextualFlowRow.<anonymous> (ContextualFlowLayout.kt:98)");
                    }
                    function4.invoke(new ContextualFlowRowScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxMainAxisSize(), flowLineInfo.getMaxCrossAxisSize(), null), Integer.valueOf(i2113), composer2, Integer.valueOf((i2114 << 3) & 112));
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2112 & 57344) | (i2112 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i2112 & 112) | (i2112 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i2112 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            contextualFlowRowOverflow2 = clip;
            horizontal3 = start;
            vertical3 = top2;
            i20 = i23;
            i21 = i24;
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            vertical3 = vertical;
            i20 = i2;
            contextualFlowRowOverflow2 = contextualFlowRowOverflow;
            horizontal3 = horizontal2;
            i21 = i3;
        }
        modifier3 = modifier2;
        vertical4 = top;
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowRow.1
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

                public final void invoke(Composer composer2, int i2113) {
                    ContextualFlowLayoutKt.ContextualFlowRow(i, modifier3, horizontal3, vertical3, vertical4, i20, i21, contextualFlowRowOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0125  */
    /* JADX WARN: Code duplicated, block: B:103:0x012e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:104:0x0130  */
    /* JADX WARN: Code duplicated, block: B:106:0x0137  */
    /* JADX WARN: Code duplicated, block: B:107:0x013f  */
    /* JADX WARN: Code duplicated, block: B:109:0x0142  */
    /* JADX WARN: Code duplicated, block: B:110:0x014e  */
    /* JADX WARN: Code duplicated, block: B:112:0x0153  */
    /* JADX WARN: Code duplicated, block: B:115:0x015f  */
    /* JADX WARN: Code duplicated, block: B:116:0x0161  */
    /* JADX WARN: Code duplicated, block: B:118:0x0165  */
    /* JADX WARN: Code duplicated, block: B:119:0x0168  */
    /* JADX WARN: Code duplicated, block: B:122:0x016f  */
    /* JADX WARN: Code duplicated, block: B:123:0x0176  */
    /* JADX WARN: Code duplicated, block: B:126:0x017e  */
    /* JADX WARN: Code duplicated, block: B:129:0x0193  */
    /* JADX WARN: Code duplicated, block: B:130:0x0195  */
    /* JADX WARN: Code duplicated, block: B:133:0x019c  */
    /* JADX WARN: Code duplicated, block: B:135:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:138:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:139:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:142:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:144:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:147:0x0225  */
    /* JADX WARN: Code duplicated, block: B:149:0x022f  */
    /* JADX WARN: Code duplicated, block: B:152:0x0243  */
    /* JADX WARN: Code duplicated, block: B:154:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x0055  */
    /* JADX WARN: Code duplicated, block: B:29:0x0059  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:32:0x0064  */
    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    /* JADX WARN: Code duplicated, block: B:38:0x0071  */
    /* JADX WARN: Code duplicated, block: B:40:0x0075  */
    /* JADX WARN: Code duplicated, block: B:42:0x007d  */
    /* JADX WARN: Code duplicated, block: B:43:0x0080  */
    /* JADX WARN: Code duplicated, block: B:48:0x008a  */
    /* JADX WARN: Code duplicated, block: B:49:0x008d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0091  */
    /* JADX WARN: Code duplicated, block: B:53:0x0099  */
    /* JADX WARN: Code duplicated, block: B:54:0x009c  */
    /* JADX WARN: Code duplicated, block: B:59:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:60:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:62:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:64:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:65:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:69:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:70:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:72:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:75:0x00da  */
    /* JADX WARN: Code duplicated, block: B:79:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:80:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:82:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:84:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:85:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:89:0x0104  */
    /* JADX WARN: Code duplicated, block: B:90:0x0107  */
    /* JADX WARN: Code duplicated, block: B:92:0x010b  */
    /* JADX WARN: Code duplicated, block: B:94:0x0111  */
    /* JADX WARN: Code duplicated, block: B:95:0x0114  */
    /* JADX WARN: Code duplicated, block: B:99:0x0123  */
    @Deprecated(message = "ContextualFlowLayouts are no longer maintained")
    public static final void ContextualFlowColumn(final int i, Modifier modifier, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, Alignment.Horizontal horizontal2, int i2, int i3, ContextualFlowColumnOverflow contextualFlowColumnOverflow, final Function4<? super ContextualFlowColumnScope, ? super Integer, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        Arrangement.Vertical vertical2;
        int i8;
        int i9;
        int i10;
        int i11;
        Alignment.Horizontal start;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        boolean z;
        final Arrangement.Horizontal horizontal3;
        final int i20;
        final ContextualFlowColumnOverflow contextualFlowColumnOverflow2;
        final Arrangement.Vertical vertical3;
        final int i21;
        final Modifier modifier3;
        final Alignment.Horizontal horizontal4;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Arrangement.Vertical top;
        int i22;
        Arrangement.Horizontal start2;
        int i23;
        int i24;
        ContextualFlowColumnOverflow clip;
        int i25;
        boolean z2;
        Object objRememberedValue;
        FlowLayoutOverflowState flowLayoutOverflowState;
        boolean z3;
        Object objRememberedValue2;
        Object obj;
        Composer composerStartRestartGroup = composer.startRestartGroup(1048542435);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(ContextualFlowColumn)P(2,6,8,1,3,4,5,7)155@7413L53,157@7520L209,172@8032L338,163@7762L608,183@8376L68:ContextualFlowLayout.kt#2w3rfo");
        if ((i5 & 1) != 0) {
            i6 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i6 = (composerStartRestartGroup.changed(i) ? 4 : 2) | i4;
        } else {
            i6 = i4;
        }
        int i26 = i5 & 2;
        if (i26 == 0) {
            if ((i4 & 48) == 0) {
                modifier2 = modifier;
                i6 |= composerStartRestartGroup.changed(modifier2) ? 32 : 16;
            }
            i7 = i5 & 4;
            if (i7 != 0) {
                if ((i4 & CollationFastLatin.LATIN_LIMIT) == 0) {
                    vertical2 = vertical;
                    if (composerStartRestartGroup.changed(vertical2)) {
                        i8 = 256;
                    } else {
                        i8 = 128;
                    }
                    i6 |= i8;
                }
                i9 = i5 & 8;
                if (i9 != 0) {
                    if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                        if (composerStartRestartGroup.changed(horizontal)) {
                            i10 = 2048;
                        } else {
                            i10 = 1024;
                        }
                        i6 |= i10;
                    }
                    i11 = i5 & 16;
                    if (i11 != 0) {
                        if ((i4 & 24576) == 0) {
                            start = horizontal2;
                            if (composerStartRestartGroup.changed(start)) {
                                i12 = 16384;
                            } else {
                                i12 = 8192;
                            }
                            i6 |= i12;
                        }
                        i13 = i5 & 32;
                        if (i13 != 0) {
                            i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                        } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                            if (composerStartRestartGroup.changed(i2)) {
                                i14 = 131072;
                            } else {
                                i14 = 65536;
                            }
                            i6 |= i14;
                        }
                        i15 = i5 & 64;
                        if (i15 != 0) {
                            i6 |= 1572864;
                        } else if ((i4 & 1572864) == 0) {
                            if (composerStartRestartGroup.changed(i3)) {
                                i16 = 1048576;
                            } else {
                                i16 = 524288;
                            }
                            i6 |= i16;
                        }
                        i17 = i5 & 128;
                        if (i17 != 0) {
                            i6 |= 12582912;
                        } else if ((i4 & 12582912) == 0) {
                            if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                                i18 = 8388608;
                            } else {
                                i18 = 4194304;
                            }
                            i6 |= i18;
                        }
                        if ((i5 & 256) != 0) {
                            i6 |= RBBIDataWrapper.FORMAT_VERSION;
                        } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                            if (composerStartRestartGroup.changedInstance(function4)) {
                                i19 = 67108864;
                            } else {
                                i19 = 33554432;
                            }
                            i6 |= i19;
                        }
                        if ((38347923 & i6) != 38347922) {
                            z = true;
                        } else {
                            z = false;
                        }
                        if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                            if (i26 != 0) {
                                modifier2 = Modifier.INSTANCE;
                            }
                            if (i7 != 0) {
                                top = Arrangement.INSTANCE.getTop();
                            } else {
                                top = vertical2;
                            }
                            if (i9 != 0) {
                                start2 = Arrangement.INSTANCE.getStart();
                                i22 = i11;
                            } else {
                                i22 = i11;
                                start2 = horizontal;
                            }
                            if (i22 != 0) {
                                start = Alignment.INSTANCE.getStart();
                            }
                            if (i13 != 0) {
                                i23 = Integer.MAX_VALUE;
                            } else {
                                i23 = i2;
                            }
                            if (i15 != 0) {
                                i24 = Integer.MAX_VALUE;
                            } else {
                                i24 = i3;
                            }
                            if (i17 != 0) {
                                clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                            } else {
                                clip = contextualFlowColumnOverflow;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                            }
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                            i25 = 29360128 & i6;
                            if (i25 == 8388608) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                            if (!z2 || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                                objRememberedValue = clip.createOverflowState$foundation_layout_release();
                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                            }
                            flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                            if (i25 == 8388608) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                            if (!z3) {
                                ArrayList arrayList = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList);
                                composerStartRestartGroup.updateRememberedValue(arrayList);
                                obj = arrayList;
                            } else {
                                obj = objRememberedValue2;
                                if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                    ArrayList arrayList2 = new ArrayList();
                                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList2);
                                    composerStartRestartGroup.updateRememberedValue(arrayList2);
                                    obj = arrayList2;
                                }
                            }
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            int i27 = i6 >> 6;
                            SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(4);
                                }

                                @Override // kotlin.jvm.functions.Function4
                                public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                    invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(int i28, FlowLineInfo flowLineInfo, Composer composer2, int i29) {
                                    ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1048264111, i29, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                                    }
                                    function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i28), composer2, Integer.valueOf((i29 << 3) & 112));
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i27 & 57344) | (i27 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i27 & 112) | (i27 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i27 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            contextualFlowColumnOverflow2 = clip;
                            vertical3 = top;
                            horizontal3 = start2;
                            i20 = i23;
                            i21 = i24;
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            horizontal3 = horizontal;
                            i20 = i2;
                            contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                            vertical3 = vertical2;
                            i21 = i3;
                        }
                        modifier3 = modifier2;
                        horizontal4 = start;
                        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                                    ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                                }
                            });
                        }
                    }
                    i6 |= 24576;
                    start = horizontal2;
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            top = Arrangement.INSTANCE.getTop();
                        } else {
                            top = vertical2;
                        }
                        if (i9 != 0) {
                            start2 = Arrangement.INSTANCE.getStart();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            start2 = horizontal;
                        }
                        if (i22 != 0) {
                            start = Alignment.INSTANCE.getStart();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowColumnOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList3 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList3);
                            composerStartRestartGroup.updateRememberedValue(arrayList3);
                            obj = arrayList3;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList4 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList4);
                                composerStartRestartGroup.updateRememberedValue(arrayList4);
                                obj = arrayList4;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i28 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i29, FlowLineInfo flowLineInfo, Composer composer2, int i210) {
                                ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1048264111, i210, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                                }
                                function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i29), composer2, Integer.valueOf((i210 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i28 & 57344) | (i28 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i28 & 112) | (i28 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i28 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowColumnOverflow2 = clip;
                        vertical3 = top;
                        horizontal3 = start2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        horizontal3 = horizontal;
                        i20 = i2;
                        contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                        vertical3 = vertical2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    horizontal4 = start;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                                ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
                i11 = i5 & 16;
                if (i11 != 0) {
                    if ((i4 & 24576) == 0) {
                        start = horizontal2;
                        if (composerStartRestartGroup.changed(start)) {
                            i12 = 16384;
                        } else {
                            i12 = 8192;
                        }
                        i6 |= i12;
                    }
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            top = Arrangement.INSTANCE.getTop();
                        } else {
                            top = vertical2;
                        }
                        if (i9 != 0) {
                            start2 = Arrangement.INSTANCE.getStart();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            start2 = horizontal;
                        }
                        if (i22 != 0) {
                            start = Alignment.INSTANCE.getStart();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowColumnOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList5 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList5);
                            composerStartRestartGroup.updateRememberedValue(arrayList5);
                            obj = arrayList5;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList6 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList6);
                                composerStartRestartGroup.updateRememberedValue(arrayList6);
                                obj = arrayList6;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i29 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i210, FlowLineInfo flowLineInfo, Composer composer2, int i211) {
                                ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1048264111, i211, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                                }
                                function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i210), composer2, Integer.valueOf((i211 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i29 & 57344) | (i29 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i29 & 112) | (i29 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i29 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowColumnOverflow2 = clip;
                        vertical3 = top;
                        horizontal3 = start2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        horizontal3 = horizontal;
                        i20 = i2;
                        contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                        vertical3 = vertical2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    horizontal4 = start;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                                ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= 24576;
                start = horizontal2;
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        top = Arrangement.INSTANCE.getTop();
                    } else {
                        top = vertical2;
                    }
                    if (i9 != 0) {
                        start2 = Arrangement.INSTANCE.getStart();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        start2 = horizontal;
                    }
                    if (i22 != 0) {
                        start = Alignment.INSTANCE.getStart();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowColumnOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList7 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList7);
                        composerStartRestartGroup.updateRememberedValue(arrayList7);
                        obj = arrayList7;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList8 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList8);
                            composerStartRestartGroup.updateRememberedValue(arrayList8);
                            obj = arrayList8;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i210 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i211, FlowLineInfo flowLineInfo, Composer composer2, int i212) {
                            ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048264111, i212, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                            }
                            function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i211), composer2, Integer.valueOf((i212 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i210 & 57344) | (i210 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i210 & 112) | (i210 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i210 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowColumnOverflow2 = clip;
                    vertical3 = top;
                    horizontal3 = start2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    horizontal3 = horizontal;
                    i20 = i2;
                    contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                    vertical3 = vertical2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                horizontal4 = start;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                            ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= CollationFastLatin.LATIN_LIMIT;
            vertical2 = vertical;
            i9 = i5 & 8;
            if (i9 != 0) {
                if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i10 = 2048;
                    } else {
                        i10 = 1024;
                    }
                    i6 |= i10;
                }
                i11 = i5 & 16;
                if (i11 != 0) {
                    if ((i4 & 24576) == 0) {
                        start = horizontal2;
                        if (composerStartRestartGroup.changed(start)) {
                            i12 = 16384;
                        } else {
                            i12 = 8192;
                        }
                        i6 |= i12;
                    }
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            top = Arrangement.INSTANCE.getTop();
                        } else {
                            top = vertical2;
                        }
                        if (i9 != 0) {
                            start2 = Arrangement.INSTANCE.getStart();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            start2 = horizontal;
                        }
                        if (i22 != 0) {
                            start = Alignment.INSTANCE.getStart();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowColumnOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList9 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList9);
                            composerStartRestartGroup.updateRememberedValue(arrayList9);
                            obj = arrayList9;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList10 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList10);
                                composerStartRestartGroup.updateRememberedValue(arrayList10);
                                obj = arrayList10;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i211 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i212, FlowLineInfo flowLineInfo, Composer composer2, int i213) {
                                ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1048264111, i213, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                                }
                                function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i212), composer2, Integer.valueOf((i213 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i211 & 57344) | (i211 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i211 & 112) | (i211 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i211 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowColumnOverflow2 = clip;
                        vertical3 = top;
                        horizontal3 = start2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        horizontal3 = horizontal;
                        i20 = i2;
                        contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                        vertical3 = vertical2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    horizontal4 = start;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                                ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= 24576;
                start = horizontal2;
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        top = Arrangement.INSTANCE.getTop();
                    } else {
                        top = vertical2;
                    }
                    if (i9 != 0) {
                        start2 = Arrangement.INSTANCE.getStart();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        start2 = horizontal;
                    }
                    if (i22 != 0) {
                        start = Alignment.INSTANCE.getStart();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowColumnOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList11 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList11);
                        composerStartRestartGroup.updateRememberedValue(arrayList11);
                        obj = arrayList11;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList12 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList12);
                            composerStartRestartGroup.updateRememberedValue(arrayList12);
                            obj = arrayList12;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i212 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i213, FlowLineInfo flowLineInfo, Composer composer2, int i214) {
                            ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048264111, i214, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                            }
                            function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i213), composer2, Integer.valueOf((i214 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i212 & 57344) | (i212 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i212 & 112) | (i212 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i212 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowColumnOverflow2 = clip;
                    vertical3 = top;
                    horizontal3 = start2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    horizontal3 = horizontal;
                    i20 = i2;
                    contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                    vertical3 = vertical2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                horizontal4 = start;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                            ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
            i11 = i5 & 16;
            if (i11 != 0) {
                if ((i4 & 24576) == 0) {
                    start = horizontal2;
                    if (composerStartRestartGroup.changed(start)) {
                        i12 = 16384;
                    } else {
                        i12 = 8192;
                    }
                    i6 |= i12;
                }
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        top = Arrangement.INSTANCE.getTop();
                    } else {
                        top = vertical2;
                    }
                    if (i9 != 0) {
                        start2 = Arrangement.INSTANCE.getStart();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        start2 = horizontal;
                    }
                    if (i22 != 0) {
                        start = Alignment.INSTANCE.getStart();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowColumnOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList13 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList13);
                        composerStartRestartGroup.updateRememberedValue(arrayList13);
                        obj = arrayList13;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList14 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList14);
                            composerStartRestartGroup.updateRememberedValue(arrayList14);
                            obj = arrayList14;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i213 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i214, FlowLineInfo flowLineInfo, Composer composer2, int i215) {
                            ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048264111, i215, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                            }
                            function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i214), composer2, Integer.valueOf((i215 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i213 & 57344) | (i213 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i213 & 112) | (i213 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i213 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowColumnOverflow2 = clip;
                    vertical3 = top;
                    horizontal3 = start2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    horizontal3 = horizontal;
                    i20 = i2;
                    contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                    vertical3 = vertical2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                horizontal4 = start;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                            ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= 24576;
            start = horizontal2;
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    top = Arrangement.INSTANCE.getTop();
                } else {
                    top = vertical2;
                }
                if (i9 != 0) {
                    start2 = Arrangement.INSTANCE.getStart();
                    i22 = i11;
                } else {
                    i22 = i11;
                    start2 = horizontal;
                }
                if (i22 != 0) {
                    start = Alignment.INSTANCE.getStart();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowColumnOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList15 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList15);
                    composerStartRestartGroup.updateRememberedValue(arrayList15);
                    obj = arrayList15;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList16 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList16);
                        composerStartRestartGroup.updateRememberedValue(arrayList16);
                        obj = arrayList16;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i214 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i215, FlowLineInfo flowLineInfo, Composer composer2, int i216) {
                        ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048264111, i216, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                        }
                        function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i215), composer2, Integer.valueOf((i216 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i214 & 57344) | (i214 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i214 & 112) | (i214 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i214 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowColumnOverflow2 = clip;
                vertical3 = top;
                horizontal3 = start2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                horizontal3 = horizontal;
                i20 = i2;
                contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                vertical3 = vertical2;
                i21 = i3;
            }
            modifier3 = modifier2;
            horizontal4 = start;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                        ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= 48;
        modifier2 = modifier;
        i7 = i5 & 4;
        if (i7 != 0) {
            if ((i4 & CollationFastLatin.LATIN_LIMIT) == 0) {
                vertical2 = vertical;
                if (composerStartRestartGroup.changed(vertical2)) {
                    i8 = 256;
                } else {
                    i8 = 128;
                }
                i6 |= i8;
            }
            i9 = i5 & 8;
            if (i9 != 0) {
                if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i10 = 2048;
                    } else {
                        i10 = 1024;
                    }
                    i6 |= i10;
                }
                i11 = i5 & 16;
                if (i11 != 0) {
                    if ((i4 & 24576) == 0) {
                        start = horizontal2;
                        if (composerStartRestartGroup.changed(start)) {
                            i12 = 16384;
                        } else {
                            i12 = 8192;
                        }
                        i6 |= i12;
                    }
                    i13 = i5 & 32;
                    if (i13 != 0) {
                        i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                    } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                        if (composerStartRestartGroup.changed(i2)) {
                            i14 = 131072;
                        } else {
                            i14 = 65536;
                        }
                        i6 |= i14;
                    }
                    i15 = i5 & 64;
                    if (i15 != 0) {
                        i6 |= 1572864;
                    } else if ((i4 & 1572864) == 0) {
                        if (composerStartRestartGroup.changed(i3)) {
                            i16 = 1048576;
                        } else {
                            i16 = 524288;
                        }
                        i6 |= i16;
                    }
                    i17 = i5 & 128;
                    if (i17 != 0) {
                        i6 |= 12582912;
                    } else if ((i4 & 12582912) == 0) {
                        if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                            i18 = 8388608;
                        } else {
                            i18 = 4194304;
                        }
                        i6 |= i18;
                    }
                    if ((i5 & 256) != 0) {
                        i6 |= RBBIDataWrapper.FORMAT_VERSION;
                    } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changedInstance(function4)) {
                            i19 = 67108864;
                        } else {
                            i19 = 33554432;
                        }
                        i6 |= i19;
                    }
                    if ((38347923 & i6) != 38347922) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                        if (i26 != 0) {
                            modifier2 = Modifier.INSTANCE;
                        }
                        if (i7 != 0) {
                            top = Arrangement.INSTANCE.getTop();
                        } else {
                            top = vertical2;
                        }
                        if (i9 != 0) {
                            start2 = Arrangement.INSTANCE.getStart();
                            i22 = i11;
                        } else {
                            i22 = i11;
                            start2 = horizontal;
                        }
                        if (i22 != 0) {
                            start = Alignment.INSTANCE.getStart();
                        }
                        if (i13 != 0) {
                            i23 = Integer.MAX_VALUE;
                        } else {
                            i23 = i2;
                        }
                        if (i15 != 0) {
                            i24 = Integer.MAX_VALUE;
                        } else {
                            i24 = i3;
                        }
                        if (i17 != 0) {
                            clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                        } else {
                            clip = contextualFlowColumnOverflow;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                        }
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        i25 = 29360128 & i6;
                        if (i25 == 8388608) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (!z2) {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        } else {
                            objRememberedValue = clip.createOverflowState$foundation_layout_release();
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                        if (i25 == 8388608) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                        if (!z3) {
                            ArrayList arrayList17 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList17);
                            composerStartRestartGroup.updateRememberedValue(arrayList17);
                            obj = arrayList17;
                        } else {
                            obj = objRememberedValue2;
                            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                ArrayList arrayList18 = new ArrayList();
                                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList18);
                                composerStartRestartGroup.updateRememberedValue(arrayList18);
                                obj = arrayList18;
                            }
                        }
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        int i215 = i6 >> 6;
                        SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(4);
                            }

                            @Override // kotlin.jvm.functions.Function4
                            public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                                invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(int i216, FlowLineInfo flowLineInfo, Composer composer2, int i217) {
                                ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1048264111, i217, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                                }
                                function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i216), composer2, Integer.valueOf((i217 << 3) & 112));
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composerStartRestartGroup, 54), composerStartRestartGroup, (i215 & 57344) | (i215 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i215 & 112) | (i215 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i215 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        contextualFlowColumnOverflow2 = clip;
                        vertical3 = top;
                        horizontal3 = start2;
                        i20 = i23;
                        i21 = i24;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        horizontal3 = horizontal;
                        i20 = i2;
                        contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                        vertical3 = vertical2;
                        i21 = i3;
                    }
                    modifier3 = modifier2;
                    horizontal4 = start;
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                                ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                            }
                        });
                    }
                }
                i6 |= 24576;
                start = horizontal2;
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        top = Arrangement.INSTANCE.getTop();
                    } else {
                        top = vertical2;
                    }
                    if (i9 != 0) {
                        start2 = Arrangement.INSTANCE.getStart();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        start2 = horizontal;
                    }
                    if (i22 != 0) {
                        start = Alignment.INSTANCE.getStart();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowColumnOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList19 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList19);
                        composerStartRestartGroup.updateRememberedValue(arrayList19);
                        obj = arrayList19;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList110 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList110);
                            composerStartRestartGroup.updateRememberedValue(arrayList110);
                            obj = arrayList110;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i216 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i217, FlowLineInfo flowLineInfo, Composer composer2, int i218) {
                            ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048264111, i218, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                            }
                            function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i217), composer2, Integer.valueOf((i218 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i216 & 57344) | (i216 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i216 & 112) | (i216 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i216 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowColumnOverflow2 = clip;
                    vertical3 = top;
                    horizontal3 = start2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    horizontal3 = horizontal;
                    i20 = i2;
                    contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                    vertical3 = vertical2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                horizontal4 = start;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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
                            ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
            i11 = i5 & 16;
            if (i11 != 0) {
                if ((i4 & 24576) == 0) {
                    start = horizontal2;
                    if (composerStartRestartGroup.changed(start)) {
                        i12 = 16384;
                    } else {
                        i12 = 8192;
                    }
                    i6 |= i12;
                }
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        top = Arrangement.INSTANCE.getTop();
                    } else {
                        top = vertical2;
                    }
                    if (i9 != 0) {
                        start2 = Arrangement.INSTANCE.getStart();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        start2 = horizontal;
                    }
                    if (i22 != 0) {
                        start = Alignment.INSTANCE.getStart();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowColumnOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList111 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList111);
                        composerStartRestartGroup.updateRememberedValue(arrayList111);
                        obj = arrayList111;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList112 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList112);
                            composerStartRestartGroup.updateRememberedValue(arrayList112);
                            obj = arrayList112;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i217 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i218, FlowLineInfo flowLineInfo, Composer composer2, int i219) {
                            ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048264111, i219, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                            }
                            function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i218), composer2, Integer.valueOf((i219 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i217 & 57344) | (i217 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i217 & 112) | (i217 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i217 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowColumnOverflow2 = clip;
                    vertical3 = top;
                    horizontal3 = start2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    horizontal3 = horizontal;
                    i20 = i2;
                    contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                    vertical3 = vertical2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                horizontal4 = start;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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

                        public final void invoke(Composer composer2, int i218) {
                            ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= 24576;
            start = horizontal2;
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    top = Arrangement.INSTANCE.getTop();
                } else {
                    top = vertical2;
                }
                if (i9 != 0) {
                    start2 = Arrangement.INSTANCE.getStart();
                    i22 = i11;
                } else {
                    i22 = i11;
                    start2 = horizontal;
                }
                if (i22 != 0) {
                    start = Alignment.INSTANCE.getStart();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowColumnOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList113 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList113);
                    composerStartRestartGroup.updateRememberedValue(arrayList113);
                    obj = arrayList113;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList114 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList114);
                        composerStartRestartGroup.updateRememberedValue(arrayList114);
                        obj = arrayList114;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i218 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i219, FlowLineInfo flowLineInfo, Composer composer2, int i2110) {
                        ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048264111, i2110, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                        }
                        function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i219), composer2, Integer.valueOf((i2110 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i218 & 57344) | (i218 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i218 & 112) | (i218 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i218 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowColumnOverflow2 = clip;
                vertical3 = top;
                horizontal3 = start2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                horizontal3 = horizontal;
                i20 = i2;
                contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                vertical3 = vertical2;
                i21 = i3;
            }
            modifier3 = modifier2;
            horizontal4 = start;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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

                    public final void invoke(Composer composer2, int i219) {
                        ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= CollationFastLatin.LATIN_LIMIT;
        vertical2 = vertical;
        i9 = i5 & 8;
        if (i9 != 0) {
            if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                if (composerStartRestartGroup.changed(horizontal)) {
                    i10 = 2048;
                } else {
                    i10 = 1024;
                }
                i6 |= i10;
            }
            i11 = i5 & 16;
            if (i11 != 0) {
                if ((i4 & 24576) == 0) {
                    start = horizontal2;
                    if (composerStartRestartGroup.changed(start)) {
                        i12 = 16384;
                    } else {
                        i12 = 8192;
                    }
                    i6 |= i12;
                }
                i13 = i5 & 32;
                if (i13 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(i2)) {
                        i14 = 131072;
                    } else {
                        i14 = 65536;
                    }
                    i6 |= i14;
                }
                i15 = i5 & 64;
                if (i15 != 0) {
                    i6 |= 1572864;
                } else if ((i4 & 1572864) == 0) {
                    if (composerStartRestartGroup.changed(i3)) {
                        i16 = 1048576;
                    } else {
                        i16 = 524288;
                    }
                    i6 |= i16;
                }
                i17 = i5 & 128;
                if (i17 != 0) {
                    i6 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                        i18 = 8388608;
                    } else {
                        i18 = 4194304;
                    }
                    i6 |= i18;
                }
                if ((i5 & 256) != 0) {
                    i6 |= RBBIDataWrapper.FORMAT_VERSION;
                } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changedInstance(function4)) {
                        i19 = 67108864;
                    } else {
                        i19 = 33554432;
                    }
                    i6 |= i19;
                }
                if ((38347923 & i6) != 38347922) {
                    z = true;
                } else {
                    z = false;
                }
                if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                    if (i26 != 0) {
                        modifier2 = Modifier.INSTANCE;
                    }
                    if (i7 != 0) {
                        top = Arrangement.INSTANCE.getTop();
                    } else {
                        top = vertical2;
                    }
                    if (i9 != 0) {
                        start2 = Arrangement.INSTANCE.getStart();
                        i22 = i11;
                    } else {
                        i22 = i11;
                        start2 = horizontal;
                    }
                    if (i22 != 0) {
                        start = Alignment.INSTANCE.getStart();
                    }
                    if (i13 != 0) {
                        i23 = Integer.MAX_VALUE;
                    } else {
                        i23 = i2;
                    }
                    if (i15 != 0) {
                        i24 = Integer.MAX_VALUE;
                    } else {
                        i24 = i3;
                    }
                    if (i17 != 0) {
                        clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                    } else {
                        clip = contextualFlowColumnOverflow;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                    }
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    i25 = 29360128 & i6;
                    if (i25 == 8388608) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (!z2) {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    } else {
                        objRememberedValue = clip.createOverflowState$foundation_layout_release();
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                    if (i25 == 8388608) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                    if (!z3) {
                        ArrayList arrayList115 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList115);
                        composerStartRestartGroup.updateRememberedValue(arrayList115);
                        obj = arrayList115;
                    } else {
                        obj = objRememberedValue2;
                        if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                            ArrayList arrayList116 = new ArrayList();
                            clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList116);
                            composerStartRestartGroup.updateRememberedValue(arrayList116);
                            obj = arrayList116;
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    int i219 = i6 >> 6;
                    SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(4);
                        }

                        @Override // kotlin.jvm.functions.Function4
                        public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                            invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(int i2110, FlowLineInfo flowLineInfo, Composer composer2, int i2111) {
                            ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1048264111, i2111, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                            }
                            function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i2110), composer2, Integer.valueOf((i2111 << 3) & 112));
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i219 & 57344) | (i219 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i219 & 112) | (i219 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i219 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    contextualFlowColumnOverflow2 = clip;
                    vertical3 = top;
                    horizontal3 = start2;
                    i20 = i23;
                    i21 = i24;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    horizontal3 = horizontal;
                    i20 = i2;
                    contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                    vertical3 = vertical2;
                    i21 = i3;
                }
                modifier3 = modifier2;
                horizontal4 = start;
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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

                        public final void invoke(Composer composer2, int i2110) {
                            ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                        }
                    });
                }
            }
            i6 |= 24576;
            start = horizontal2;
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    top = Arrangement.INSTANCE.getTop();
                } else {
                    top = vertical2;
                }
                if (i9 != 0) {
                    start2 = Arrangement.INSTANCE.getStart();
                    i22 = i11;
                } else {
                    i22 = i11;
                    start2 = horizontal;
                }
                if (i22 != 0) {
                    start = Alignment.INSTANCE.getStart();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowColumnOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList117 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList117);
                    composerStartRestartGroup.updateRememberedValue(arrayList117);
                    obj = arrayList117;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList118 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList118);
                        composerStartRestartGroup.updateRememberedValue(arrayList118);
                        obj = arrayList118;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i2110 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i2111, FlowLineInfo flowLineInfo, Composer composer2, int i2112) {
                        ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048264111, i2112, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                        }
                        function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i2111), composer2, Integer.valueOf((i2112 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2110 & 57344) | (i2110 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i2110 & 112) | (i2110 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i2110 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowColumnOverflow2 = clip;
                vertical3 = top;
                horizontal3 = start2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                horizontal3 = horizontal;
                i20 = i2;
                contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                vertical3 = vertical2;
                i21 = i3;
            }
            modifier3 = modifier2;
            horizontal4 = start;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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

                    public final void invoke(Composer composer2, int i2111) {
                        ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
        i11 = i5 & 16;
        if (i11 != 0) {
            if ((i4 & 24576) == 0) {
                start = horizontal2;
                if (composerStartRestartGroup.changed(start)) {
                    i12 = 16384;
                } else {
                    i12 = 8192;
                }
                i6 |= i12;
            }
            i13 = i5 & 32;
            if (i13 != 0) {
                i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(i2)) {
                    i14 = 131072;
                } else {
                    i14 = 65536;
                }
                i6 |= i14;
            }
            i15 = i5 & 64;
            if (i15 != 0) {
                i6 |= 1572864;
            } else if ((i4 & 1572864) == 0) {
                if (composerStartRestartGroup.changed(i3)) {
                    i16 = 1048576;
                } else {
                    i16 = 524288;
                }
                i6 |= i16;
            }
            i17 = i5 & 128;
            if (i17 != 0) {
                i6 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                    i18 = 8388608;
                } else {
                    i18 = 4194304;
                }
                i6 |= i18;
            }
            if ((i5 & 256) != 0) {
                i6 |= RBBIDataWrapper.FORMAT_VERSION;
            } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changedInstance(function4)) {
                    i19 = 67108864;
                } else {
                    i19 = 33554432;
                }
                i6 |= i19;
            }
            if ((38347923 & i6) != 38347922) {
                z = true;
            } else {
                z = false;
            }
            if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
                if (i26 != 0) {
                    modifier2 = Modifier.INSTANCE;
                }
                if (i7 != 0) {
                    top = Arrangement.INSTANCE.getTop();
                } else {
                    top = vertical2;
                }
                if (i9 != 0) {
                    start2 = Arrangement.INSTANCE.getStart();
                    i22 = i11;
                } else {
                    i22 = i11;
                    start2 = horizontal;
                }
                if (i22 != 0) {
                    start = Alignment.INSTANCE.getStart();
                }
                if (i13 != 0) {
                    i23 = Integer.MAX_VALUE;
                } else {
                    i23 = i2;
                }
                if (i15 != 0) {
                    i24 = Integer.MAX_VALUE;
                } else {
                    i24 = i3;
                }
                if (i17 != 0) {
                    clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
                } else {
                    clip = contextualFlowColumnOverflow;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
                }
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                i25 = 29360128 & i6;
                if (i25 == 8388608) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!z2) {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                } else {
                    objRememberedValue = clip.createOverflowState$foundation_layout_release();
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
                if (i25 == 8388608) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (!z3) {
                    ArrayList arrayList119 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList119);
                    composerStartRestartGroup.updateRememberedValue(arrayList119);
                    obj = arrayList119;
                } else {
                    obj = objRememberedValue2;
                    if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                        ArrayList arrayList1110 = new ArrayList();
                        clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList1110);
                        composerStartRestartGroup.updateRememberedValue(arrayList1110);
                        obj = arrayList1110;
                    }
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                int i2111 = i6 >> 6;
                SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(4);
                    }

                    @Override // kotlin.jvm.functions.Function4
                    public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                        invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int i2112, FlowLineInfo flowLineInfo, Composer composer2, int i2113) {
                        ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1048264111, i2113, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                        }
                        function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i2112), composer2, Integer.valueOf((i2113 << 3) & 112));
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2111 & 57344) | (i2111 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i2111 & 112) | (i2111 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i2111 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                contextualFlowColumnOverflow2 = clip;
                vertical3 = top;
                horizontal3 = start2;
                i20 = i23;
                i21 = i24;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                horizontal3 = horizontal;
                i20 = i2;
                contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
                vertical3 = vertical2;
                i21 = i3;
            }
            modifier3 = modifier2;
            horizontal4 = start;
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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

                    public final void invoke(Composer composer2, int i2112) {
                        ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                    }
                });
            }
        }
        i6 |= 24576;
        start = horizontal2;
        i13 = i5 & 32;
        if (i13 != 0) {
            i6 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
        } else if ((i4 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
            if (composerStartRestartGroup.changed(i2)) {
                i14 = 131072;
            } else {
                i14 = 65536;
            }
            i6 |= i14;
        }
        i15 = i5 & 64;
        if (i15 != 0) {
            i6 |= 1572864;
        } else if ((i4 & 1572864) == 0) {
            if (composerStartRestartGroup.changed(i3)) {
                i16 = 1048576;
            } else {
                i16 = 524288;
            }
            i6 |= i16;
        }
        i17 = i5 & 128;
        if (i17 != 0) {
            i6 |= 12582912;
        } else if ((i4 & 12582912) == 0) {
            if (composerStartRestartGroup.changed(contextualFlowColumnOverflow)) {
                i18 = 8388608;
            } else {
                i18 = 4194304;
            }
            i6 |= i18;
        }
        if ((i5 & 256) != 0) {
            i6 |= RBBIDataWrapper.FORMAT_VERSION;
        } else if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 0) {
            if (composerStartRestartGroup.changedInstance(function4)) {
                i19 = 67108864;
            } else {
                i19 = 33554432;
            }
            i6 |= i19;
        }
        if ((38347923 & i6) != 38347922) {
            z = true;
        } else {
            z = false;
        }
        if (composerStartRestartGroup.shouldExecute(z, i6 & 1)) {
            if (i26 != 0) {
                modifier2 = Modifier.INSTANCE;
            }
            if (i7 != 0) {
                top = Arrangement.INSTANCE.getTop();
            } else {
                top = vertical2;
            }
            if (i9 != 0) {
                start2 = Arrangement.INSTANCE.getStart();
                i22 = i11;
            } else {
                i22 = i11;
                start2 = horizontal;
            }
            if (i22 != 0) {
                start = Alignment.INSTANCE.getStart();
            }
            if (i13 != 0) {
                i23 = Integer.MAX_VALUE;
            } else {
                i23 = i2;
            }
            if (i15 != 0) {
                i24 = Integer.MAX_VALUE;
            } else {
                i24 = i3;
            }
            if (i17 != 0) {
                clip = ContextualFlowColumnOverflow.INSTANCE.getClip();
            } else {
                clip = contextualFlowColumnOverflow;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1048542435, i6, -1, "androidx.compose.foundation.layout.ContextualFlowColumn (ContextualFlowLayout.kt:154)");
            }
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055903340, "CC(remember):ContextualFlowLayout.kt#9igjgp");
            i25 = 29360128 & i6;
            if (i25 == 8388608) {
                z2 = true;
            } else {
                z2 = false;
            }
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (!z2) {
                objRememberedValue = clip.createOverflowState$foundation_layout_release();
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            } else {
                objRememberedValue = clip.createOverflowState$foundation_layout_release();
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            flowLayoutOverflowState = (FlowLayoutOverflowState) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1055899760, "CC(remember):ContextualFlowLayout.kt#9igjgp");
            if (i25 == 8388608) {
                z3 = true;
            } else {
                z3 = false;
            }
            objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (!z3) {
                ArrayList arrayList1111 = new ArrayList();
                clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList1111);
                composerStartRestartGroup.updateRememberedValue(arrayList1111);
                obj = arrayList1111;
            } else {
                obj = objRememberedValue2;
                if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                    ArrayList arrayList1112 = new ArrayList();
                    clip.addOverflowComposables$foundation_layout_release(flowLayoutOverflowState, arrayList1112);
                    composerStartRestartGroup.updateRememberedValue(arrayList1112);
                    obj = arrayList1112;
                }
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            int i2112 = i6 >> 6;
            SubcomposeLayoutKt.SubcomposeLayout(modifier2, contextualColumnMeasureHelper(top, start2, start, i23, i24, flowLayoutOverflowState, i, (List) obj, ComposableLambdaKt.rememberComposableLambda(1048264111, true, new Function4<Integer, FlowLineInfo, Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt$ContextualFlowColumn$measurePolicy$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(4);
                }

                @Override // kotlin.jvm.functions.Function4
                public /* bridge */ /* synthetic */ Unit invoke(Integer num, FlowLineInfo flowLineInfo, Composer composer2, Integer num2) {
                    invoke(num.intValue(), flowLineInfo, composer2, num2.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(int i2113, FlowLineInfo flowLineInfo, Composer composer2, int i2114) {
                    ComposerKt.sourceInformation(composer2, "C180@8346L14:ContextualFlowLayout.kt#2w3rfo");
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1048264111, i2114, -1, "androidx.compose.foundation.layout.ContextualFlowColumn.<anonymous> (ContextualFlowLayout.kt:173)");
                    }
                    function4.invoke(new ContextualFlowColumnScopeImpl(flowLineInfo.getLineIndex(), flowLineInfo.getPositionInLine(), flowLineInfo.getMaxCrossAxisSize(), flowLineInfo.getMaxMainAxisSize(), null), Integer.valueOf(i2113), composer2, Integer.valueOf((i2114 << 3) & 112));
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2112 & 57344) | (i2112 & 14) | RBBIDataWrapper.FORMAT_VERSION | (i2112 & 112) | (i2112 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) | (i2112 & 7168) | ((i6 << 18) & 3670016)), composerStartRestartGroup, (i6 >> 3) & 14, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            contextualFlowColumnOverflow2 = clip;
            vertical3 = top;
            horizontal3 = start2;
            i20 = i23;
            i21 = i24;
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            horizontal3 = horizontal;
            i20 = i2;
            contextualFlowColumnOverflow2 = contextualFlowColumnOverflow;
            vertical3 = vertical2;
            i21 = i3;
        }
        modifier3 = modifier2;
        horizontal4 = start;
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.layout.ContextualFlowLayoutKt.ContextualFlowColumn.1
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

                public final void invoke(Composer composer2, int i2113) {
                    ContextualFlowLayoutKt.ContextualFlowColumn(i, modifier3, vertical3, horizontal3, horizontal4, i20, i21, contextualFlowColumnOverflow2, function4, composer2, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), i5);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:37:0x007f A[PHI: r4
  0x007f: PHI (r4v18 int) = (r4v16 int), (r4v19 int) binds: [B:36:0x007d, B:32:0x0076] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:63:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:68:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:71:0x0117  */
    public static final Function2<SubcomposeMeasureScope, Constraints, MeasureResult> contextualRowMeasurementHelper(Arrangement.Horizontal horizontal, Arrangement.Vertical vertical, Alignment.Vertical vertical2, int i, int i2, FlowLayoutOverflowState flowLayoutOverflowState, int i3, List<? extends Function2<? super Composer, ? super Integer, Unit>> list, Function4<? super Integer, ? super FlowLineInfo, ? super Composer, ? super Integer, Unit> function4, Composer composer, int i4) {
        int i5;
        boolean z;
        boolean z2;
        boolean z3;
        Object objRememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, 785825072, "C(contextualRowMeasurementHelper)P(1,8,3,4,5,7,2,6)395@16763L969:ContextualFlowLayout.kt#2w3rfo");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(785825072, i4, -1, "androidx.compose.foundation.layout.contextualRowMeasurementHelper (ContextualFlowLayout.kt:394)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 1139059380, "CC(remember):ContextualFlowLayout.kt#9igjgp");
        boolean z4 = ((((i4 & 14) ^ 6) > 4 && composer.changed(horizontal)) || (i4 & 6) == 4) | ((((i4 & 112) ^ 48) > 32 && composer.changed(vertical)) || (i4 & 48) == 32) | ((((i4 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) ^ CollationFastLatin.LATIN_LIMIT) > 256 && composer.changed(vertical2)) || (i4 & CollationFastLatin.LATIN_LIMIT) == 256);
        if (((i4 & 7168) ^ UCharacterProperty.SCRIPT_X_WITH_OTHER) > 2048) {
            i5 = i;
            if (composer.changed(i5)) {
                z = true;
            }
            boolean zChanged = z4 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576);
            if (((234881024 & i4) ^ RBBIDataWrapper.FORMAT_VERSION) > 67108864 || !composer.changed(function4)) {
                z2 = (i4 & RBBIDataWrapper.FORMAT_VERSION) == 67108864;
            }
            z3 = zChanged | z2;
            objRememberedValue = composer.rememberedValue();
            if (!z3 || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new FlowMeasureLazyPolicy(true, horizontal, vertical, horizontal.getSpacing(), CrossAxisAlignment.INSTANCE.vertical$foundation_layout_release(vertical2), vertical.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
                composer.updateRememberedValue(objRememberedValue);
            }
            Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function2 = (Function2) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function2;
        }
        i5 = i;
        if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 2048) {
            z = true;
        } else {
            z = false;
        }
        boolean zChanged2 = z4 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576);
        if (((234881024 & i4) ^ RBBIDataWrapper.FORMAT_VERSION) > 67108864) {
        }
        if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 67108864) {
        }
        z3 = zChanged2 | z2;
        objRememberedValue = composer.rememberedValue();
        if (!z3) {
            objRememberedValue = new FlowMeasureLazyPolicy(true, horizontal, vertical, horizontal.getSpacing(), CrossAxisAlignment.INSTANCE.vertical$foundation_layout_release(vertical2), vertical.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
            composer.updateRememberedValue(objRememberedValue);
        } else {
            objRememberedValue = new FlowMeasureLazyPolicy(true, horizontal, vertical, horizontal.getSpacing(), CrossAxisAlignment.INSTANCE.vertical$foundation_layout_release(vertical2), vertical.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
            composer.updateRememberedValue(objRememberedValue);
        }
        Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function3 = (Function2) objRememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return function3;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x007f A[PHI: r4
  0x007f: PHI (r4v18 int) = (r4v16 int), (r4v19 int) binds: [B:36:0x007d, B:32:0x0076] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:63:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:68:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:71:0x0117  */
    public static final Function2<SubcomposeMeasureScope, Constraints, MeasureResult> contextualColumnMeasureHelper(Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, Alignment.Horizontal horizontal2, int i, int i2, FlowLayoutOverflowState flowLayoutOverflowState, int i3, List<? extends Function2<? super Composer, ? super Integer, Unit>> list, Function4<? super Integer, ? super FlowLineInfo, ? super Composer, ? super Integer, Unit> function4, Composer composer, int i4) {
        int i5;
        boolean z;
        boolean z2;
        boolean z3;
        Object objRememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, -1985535130, "C(contextualColumnMeasureHelper)P(8,1,3,4,5,7,2,6)435@18251L976:ContextualFlowLayout.kt#2w3rfo");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-1985535130, i4, -1, "androidx.compose.foundation.layout.contextualColumnMeasureHelper (ContextualFlowLayout.kt:434)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, -1978145909, "CC(remember):ContextualFlowLayout.kt#9igjgp");
        boolean z4 = ((((i4 & 14) ^ 6) > 4 && composer.changed(vertical)) || (i4 & 6) == 4) | ((((i4 & 112) ^ 48) > 32 && composer.changed(horizontal)) || (i4 & 48) == 32) | ((((i4 & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) ^ CollationFastLatin.LATIN_LIMIT) > 256 && composer.changed(horizontal2)) || (i4 & CollationFastLatin.LATIN_LIMIT) == 256);
        if (((i4 & 7168) ^ UCharacterProperty.SCRIPT_X_WITH_OTHER) > 2048) {
            i5 = i;
            if (composer.changed(i5)) {
                z = true;
            }
            boolean zChanged = z4 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576);
            if (((234881024 & i4) ^ RBBIDataWrapper.FORMAT_VERSION) > 67108864 || !composer.changed(function4)) {
                z2 = (i4 & RBBIDataWrapper.FORMAT_VERSION) == 67108864;
            }
            z3 = zChanged | z2;
            objRememberedValue = composer.rememberedValue();
            if (!z3 || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new FlowMeasureLazyPolicy(false, horizontal, vertical, vertical.getSpacing(), CrossAxisAlignment.INSTANCE.horizontal$foundation_layout_release(horizontal2), horizontal.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
                composer.updateRememberedValue(objRememberedValue);
            }
            Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function2 = (Function2) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function2;
        }
        i5 = i;
        if ((i4 & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 2048) {
            z = true;
        } else {
            z = false;
        }
        boolean zChanged2 = z4 | z | ((((57344 & i4) ^ 24576) <= 16384 && composer.changed(i2)) || (i4 & 24576) == 16384) | composer.changed(flowLayoutOverflowState) | ((((3670016 & i4) ^ 1572864) <= 1048576 && composer.changed(i3)) || (i4 & 1572864) == 1048576);
        if (((234881024 & i4) ^ RBBIDataWrapper.FORMAT_VERSION) > 67108864) {
        }
        if ((i4 & RBBIDataWrapper.FORMAT_VERSION) == 67108864) {
        }
        z3 = zChanged2 | z2;
        objRememberedValue = composer.rememberedValue();
        if (!z3) {
            objRememberedValue = new FlowMeasureLazyPolicy(false, horizontal, vertical, vertical.getSpacing(), CrossAxisAlignment.INSTANCE.horizontal$foundation_layout_release(horizontal2), horizontal.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
            composer.updateRememberedValue(objRememberedValue);
        } else {
            objRememberedValue = new FlowMeasureLazyPolicy(false, horizontal, vertical, vertical.getSpacing(), CrossAxisAlignment.INSTANCE.horizontal$foundation_layout_release(horizontal2), horizontal.getSpacing(), i3, i2, i5, flowLayoutOverflowState, list, function4, null).getMeasurePolicy();
            composer.updateRememberedValue(objRememberedValue);
        }
        Function2<SubcomposeMeasureScope, Constraints, MeasureResult> function3 = (Function2) objRememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return function3;
    }
}
