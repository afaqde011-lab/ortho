package com.rajat.pdfviewer.compose;

import android.content.Context;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.viewinterop.AndroidView_androidKt;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.lifecycle.compose.LocalLifecycleOwnerKt;
import com.ibm.icu.text.ArabicShaping;
import com.ibm.icu.text.DateTimePatternGenerator;
import com.ibm.icu.text.Normalizer;
import com.rajat.pdfviewer.HeaderData;
import com.rajat.pdfviewer.PdfRendererView;
import com.rajat.pdfviewer.util.CacheStrategy;
import com.rajat.pdfviewer.util.PdfSource;
import java.io.File;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;

/* JADX INFO: compiled from: PdfRendererCompose.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000N\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\u001ay\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0016\b\u0002\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013H\u0007¢\u0006\u0002\u0010\u0015¨\u0006\u0016²\u0006\f\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u008a\u008e\u0002²\u0006\n\u0010\u0019\u001a\u00020\u001aX\u008a\u008e\u0002"}, d2 = {"PdfRendererViewCompose", "", "source", "Lcom/rajat/pdfviewer/util/PdfSource;", "modifier", "Landroidx/compose/ui/Modifier;", "headers", "Lcom/rajat/pdfviewer/HeaderData;", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "lifecycleOwner", "Landroidx/lifecycle/LifecycleOwner;", "jumpToPage", "", "statusCallBack", "Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;", "zoomListener", "Lcom/rajat/pdfviewer/PdfRendererView$ZoomListener;", "onReady", "Lkotlin/Function1;", "Lcom/rajat/pdfviewer/PdfRendererView;", "(Lcom/rajat/pdfviewer/util/PdfSource;Landroidx/compose/ui/Modifier;Lcom/rajat/pdfviewer/HeaderData;Lcom/rajat/pdfviewer/util/CacheStrategy;Landroidx/lifecycle/LifecycleOwner;Ljava/lang/Integer;Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;Lcom/rajat/pdfviewer/PdfRendererView$ZoomListener;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V", "pdfViewer_release", "resolvedFile", "Ljava/io/File;", "hasInit", ""}, k = 2, mv = {2, 1, 0}, xi = 48)
public final class PdfRendererComposeKt {
    /* JADX WARN: Code duplicated, block: B:101:0x012a  */
    /* JADX WARN: Code duplicated, block: B:103:0x0130  */
    /* JADX WARN: Code duplicated, block: B:104:0x0133  */
    /* JADX WARN: Code duplicated, block: B:113:0x0159  */
    /* JADX WARN: Code duplicated, block: B:115:0x0166  */
    /* JADX WARN: Code duplicated, block: B:125:0x0186 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:126:0x0188  */
    /* JADX WARN: Code duplicated, block: B:129:0x0191  */
    /* JADX WARN: Code duplicated, block: B:131:0x019c  */
    /* JADX WARN: Code duplicated, block: B:132:0x019f  */
    /* JADX WARN: Code duplicated, block: B:135:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:136:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:138:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:140:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:141:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:143:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:144:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:146:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:149:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:152:0x0216  */
    /* JADX WARN: Code duplicated, block: B:153:0x0222  */
    /* JADX WARN: Code duplicated, block: B:156:0x0239  */
    /* JADX WARN: Code duplicated, block: B:162:0x0247  */
    /* JADX WARN: Code duplicated, block: B:165:0x024f  */
    /* JADX WARN: Code duplicated, block: B:167:0x0257  */
    /* JADX WARN: Code duplicated, block: B:170:0x0272  */
    /* JADX WARN: Code duplicated, block: B:176:0x0280  */
    /* JADX WARN: Code duplicated, block: B:179:0x0293  */
    /* JADX WARN: Code duplicated, block: B:181:0x029b  */
    /* JADX WARN: Code duplicated, block: B:184:0x02ba  */
    /* JADX WARN: Code duplicated, block: B:190:0x02c8  */
    /* JADX WARN: Code duplicated, block: B:193:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:195:0x02d7  */
    /* JADX WARN: Code duplicated, block: B:198:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:204:0x0308  */
    /* JADX WARN: Code duplicated, block: B:207:0x0312  */
    /* JADX WARN: Code duplicated, block: B:208:0x0314  */
    /* JADX WARN: Code duplicated, block: B:211:0x0321  */
    /* JADX WARN: Code duplicated, block: B:212:0x0323  */
    /* JADX WARN: Code duplicated, block: B:215:0x032d  */
    /* JADX WARN: Code duplicated, block: B:217:0x0335  */
    /* JADX WARN: Code duplicated, block: B:220:0x035b  */
    /* JADX WARN: Code duplicated, block: B:226:0x0369  */
    /* JADX WARN: Code duplicated, block: B:229:0x0374  */
    /* JADX WARN: Code duplicated, block: B:232:0x037f  */
    /* JADX WARN: Code duplicated, block: B:236:0x039f  */
    /* JADX WARN: Code duplicated, block: B:242:0x03ad  */
    /* JADX WARN: Code duplicated, block: B:245:0x03b7  */
    /* JADX WARN: Code duplicated, block: B:251:0x03c5  */
    /* JADX WARN: Code duplicated, block: B:254:0x03d7  */
    /* JADX WARN: Code duplicated, block: B:255:0x03d9  */
    /* JADX WARN: Code duplicated, block: B:258:0x03e7  */
    /* JADX WARN: Code duplicated, block: B:262:0x03f3  */
    /* JADX WARN: Code duplicated, block: B:265:0x042e  */
    /* JADX WARN: Code duplicated, block: B:269:0x0442  */
    /* JADX WARN: Code duplicated, block: B:271:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:29:0x005d  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:33:0x0069  */
    /* JADX WARN: Code duplicated, block: B:34:0x006c  */
    /* JADX WARN: Code duplicated, block: B:37:0x0072  */
    /* JADX WARN: Code duplicated, block: B:40:0x0078  */
    /* JADX WARN: Code duplicated, block: B:41:0x007b  */
    /* JADX WARN: Code duplicated, block: B:43:0x007f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x0081  */
    /* JADX WARN: Code duplicated, block: B:45:0x0083  */
    /* JADX WARN: Code duplicated, block: B:48:0x0091  */
    /* JADX WARN: Code duplicated, block: B:49:0x0094  */
    /* JADX WARN: Code duplicated, block: B:53:0x009b  */
    /* JADX WARN: Code duplicated, block: B:55:0x009f  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:58:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:61:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:64:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:65:0x00be  */
    /* JADX WARN: Code duplicated, block: B:67:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:69:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:70:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d7 A[PHI: r19
  0x00d7: PHI (r19v11 int) = (r19v0 int), (r19v6 int), (r19v7 int) binds: [B:73:0x00d5, B:83:0x00f2, B:82:0x00ef] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:75:0x00da  */
    /* JADX WARN: Code duplicated, block: B:77:0x00de  */
    /* JADX WARN: Code duplicated, block: B:79:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:80:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:82:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:83:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:86:0x00fd A[PHI: r22
  0x00fd: PHI (r22v8 int) = (r22v0 int), (r22v5 int), (r22v6 int) binds: [B:85:0x00fb, B:95:0x0116, B:94:0x0113] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:87:0x0100  */
    /* JADX WARN: Code duplicated, block: B:89:0x0104  */
    /* JADX WARN: Code duplicated, block: B:91:0x0108  */
    /* JADX WARN: Code duplicated, block: B:92:0x010d  */
    /* JADX WARN: Code duplicated, block: B:94:0x0113  */
    /* JADX WARN: Code duplicated, block: B:95:0x0116  */
    /* JADX WARN: Code duplicated, block: B:98:0x011f  */
    /* JADX WARN: Code duplicated, block: B:99:0x0124  */
    public static final void PdfRendererViewCompose(final PdfSource source, Modifier modifier, HeaderData headerData, CacheStrategy cacheStrategy, LifecycleOwner lifecycleOwner, Integer num, PdfRendererView.StatusCallBack statusCallBack, PdfRendererView.ZoomListener zoomListener, Function1<? super PdfRendererView, Unit> function1, Composer composer, final int i, final int i2) {
        int i3;
        Modifier modifier2;
        HeaderData headerData2;
        int i4;
        int iOrdinal;
        int i5;
        LifecycleOwner lifecycleOwner2;
        int i6;
        final Integer num2;
        int i7;
        int i8;
        int i9;
        boolean zChangedInstance;
        int i10;
        int i11;
        boolean zChangedInstance2;
        int i12;
        final Function1<? super PdfRendererView, Unit> function2;
        int i13;
        CacheStrategy cacheStrategy2;
        LifecycleOwner lifecycleOwner3;
        final PdfRendererView.StatusCallBack statusCallBack2;
        final PdfRendererView.ZoomListener zoomListener2;
        Context context;
        Object objRememberedValue;
        final CacheStrategy cacheStrategy3;
        final MutableState mutableState;
        int i14;
        boolean z;
        Object objRememberedValue2;
        final MutableState mutableState2;
        boolean z2;
        boolean zChanged;
        PdfRendererComposeKt$PdfRendererViewCompose$1$1 pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue;
        boolean z3;
        Object objRememberedValue3;
        final MutableState mutableState3;
        boolean z4;
        boolean z5;
        boolean z6;
        boolean z7;
        Object objRememberedValue4;
        final PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1 pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1;
        int i15;
        boolean z8;
        boolean z9;
        Object objRememberedValue5;
        PdfRendererView.StatusCallBack statusCallBack3;
        boolean z10;
        boolean z11;
        boolean z12;
        boolean zChanged2;
        Object objRememberedValue6;
        Composer composer2;
        final CacheStrategy cacheStrategy4;
        final LifecycleOwner lifecycleOwner4;
        final Modifier modifier3;
        final PdfRendererView.StatusCallBack statusCallBack4;
        final PdfRendererView.ZoomListener zoomListener3;
        final Integer num3;
        final HeaderData headerData3;
        final Function1<? super PdfRendererView, Unit> function3;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(source, "source");
        Composer composerStartRestartGroup = composer.startRestartGroup(-502458047);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(PdfRendererViewCompose)P(6,4,1!1,3!1,7,8)33@1320L7,34@1349L51,37@1458L48,38@1534L143,38@1511L166,45@1737L42,48@1862L1129,81@3028L224,88@3271L1258,80@2997L1567:PdfRendererCompose.kt#jq4ckl");
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = ((i & 8) == 0 ? composerStartRestartGroup.changed(source) : composerStartRestartGroup.changedInstance(source) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        int i16 = i2 & 2;
        if (i16 == 0) {
            if ((i & 48) == 0) {
                modifier2 = modifier;
                i3 |= composerStartRestartGroup.changed(modifier2) ? 32 : 16;
            }
            if ((i & 384) == 0) {
                if ((i2 & 4) == 0) {
                    headerData2 = headerData;
                    int i17 = composerStartRestartGroup.changedInstance(headerData2) ? 256 : 128;
                    i3 |= i17;
                } else {
                    headerData2 = headerData;
                }
                i3 |= i17;
            } else {
                headerData2 = headerData;
            }
            i4 = i2 & 8;
            if (i4 != 0) {
                i3 |= 3072;
            } else if ((i & 3072) == 0) {
                if (cacheStrategy == null) {
                    iOrdinal = -1;
                } else {
                    iOrdinal = cacheStrategy.ordinal();
                }
                if (composerStartRestartGroup.changed(iOrdinal)) {
                    i5 = DateTimePatternGenerator.MATCH_HOUR_FIELD_LENGTH;
                } else {
                    i5 = LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY;
                }
                i3 |= i5;
            }
            if ((i & 24576) == 0) {
                if ((i2 & 16) == 0) {
                    lifecycleOwner2 = lifecycleOwner;
                    int i18 = composerStartRestartGroup.changedInstance(lifecycleOwner2) ? 16384 : 8192;
                    i3 |= i18;
                } else {
                    lifecycleOwner2 = lifecycleOwner;
                }
                i3 |= i18;
            } else {
                lifecycleOwner2 = lifecycleOwner;
            }
            i6 = i2 & 32;
            if (i6 != 0) {
                i3 |= 196608;
                num2 = num;
            } else {
                num2 = num;
                if ((i & 196608) == 0) {
                    if (composerStartRestartGroup.changed(num2)) {
                        i7 = Normalizer.INPUT_IS_FCD;
                    } else {
                        i7 = 65536;
                    }
                    i3 |= i7;
                }
            }
            i8 = i2 & 64;
            i9 = 1572864;
            if (i8 == 0) {
                i3 |= i9;
            } else if ((i & 1572864) == 0) {
                if ((i & ArabicShaping.SEEN_TWOCELL_NEAR) == 0) {
                    zChangedInstance = composerStartRestartGroup.changed(statusCallBack);
                } else {
                    zChangedInstance = composerStartRestartGroup.changedInstance(statusCallBack);
                }
                if (zChangedInstance) {
                    i9 = 1048576;
                } else {
                    i9 = ArabicShaping.TASHKEEL_RESIZE;
                }
                i3 |= i9;
            }
            i10 = i2 & 128;
            i11 = 12582912;
            if (i10 == 0) {
                i3 |= i11;
            } else if ((i & 12582912) == 0) {
                if ((i & ArabicShaping.YEHHAMZA_TWOCELL_NEAR) == 0) {
                    zChangedInstance2 = composerStartRestartGroup.changed(zoomListener);
                } else {
                    zChangedInstance2 = composerStartRestartGroup.changedInstance(zoomListener);
                }
                if (zChangedInstance2) {
                    i11 = 8388608;
                } else {
                    i11 = 4194304;
                }
                i3 |= i11;
            }
            i12 = i2 & 256;
            if (i12 != 0) {
                i3 |= 100663296;
                function2 = function1;
            } else {
                function2 = function1;
                if ((i & 100663296) == 0) {
                    if (composerStartRestartGroup.changedInstance(function2)) {
                        i13 = 67108864;
                    } else {
                        i13 = 33554432;
                    }
                    i3 |= i13;
                }
            }
            if ((i3 & 38347923) == 38347922 || !composerStartRestartGroup.getSkipping()) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "27@1081L7");
                if ((i & 1) != 0 || composerStartRestartGroup.getDefaultsInvalid()) {
                    if (i16 != 0) {
                        modifier2 = (Modifier) Modifier.Companion;
                    }
                    if ((i2 & 4) != 0) {
                        i3 &= -897;
                        headerData2 = new HeaderData(null, 1, null);
                    }
                    if (i4 != 0) {
                        cacheStrategy2 = CacheStrategy.MAXIMIZE_PERFORMANCE;
                    } else {
                        cacheStrategy2 = cacheStrategy;
                    }
                    if ((i2 & 16) != 0) {
                        CompositionLocal localLifecycleOwner = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume = composerStartRestartGroup.consume(localLifecycleOwner);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        lifecycleOwner3 = (LifecycleOwner) objConsume;
                        i3 &= -57345;
                    } else {
                        lifecycleOwner3 = lifecycleOwner2;
                    }
                    if (i6 != 0) {
                        num2 = null;
                    }
                    if (i8 != 0) {
                        statusCallBack2 = null;
                    } else {
                        statusCallBack2 = statusCallBack;
                    }
                    if (i10 != 0) {
                        zoomListener2 = null;
                    } else {
                        zoomListener2 = zoomListener;
                    }
                    if (i12 != 0) {
                        function2 = null;
                    }
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    if ((i2 & 4) != 0) {
                        i3 &= -897;
                    }
                    if ((i2 & 16) != 0) {
                        i3 &= -57345;
                    }
                    cacheStrategy2 = cacheStrategy;
                    statusCallBack2 = statusCallBack;
                    zoomListener2 = zoomListener;
                    lifecycleOwner3 = lifecycleOwner2;
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-502458047, i3, -1, "com.rajat.pdfviewer.compose.PdfRendererViewCompose (PdfRendererCompose.kt:32)");
                }
                CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume2 = composerStartRestartGroup.consume(localContext);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                context = (Context) objConsume2;
                composerStartRestartGroup.startReplaceGroup(1849434622);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                cacheStrategy3 = cacheStrategy2;
                if (objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                mutableState = (MutableState) objRememberedValue;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(5004770);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                i14 = i3 & 14;
                if (i14 != 4 || ((i3 & 8) != 0 && composerStartRestartGroup.changed(source))) {
                    z = true;
                } else {
                    z = false;
                }
                objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                if (z || objRememberedValue2 == Composer.Companion.getEmpty()) {
                    MutableState mutableStateMutableStateOf$default = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                    composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default);
                    objRememberedValue2 = mutableStateMutableStateOf$default;
                }
                mutableState2 = (MutableState) objRememberedValue2;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(-1746271574);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                if (i14 != 4 || ((i3 & 8) != 0 && composerStartRestartGroup.changedInstance(source))) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                zChanged = z2 | composerStartRestartGroup.changed(mutableState2) | composerStartRestartGroup.changedInstance(context);
                pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
                if (zChanged || pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue == Composer.Companion.getEmpty()) {
                    pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = new PdfRendererComposeKt$PdfRendererViewCompose$1$1(source, context, mutableState2, null);
                    composerStartRestartGroup.updateRememberedValue(pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue);
                }
                composerStartRestartGroup.endReplaceGroup();
                EffectsKt.LaunchedEffect(source, (Function2) pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue, composerStartRestartGroup, i14);
                composerStartRestartGroup.startReplaceGroup(5004770);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                if (i14 != 4 || ((i3 & 8) != 0 && composerStartRestartGroup.changed(source))) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                objRememberedValue3 = composerStartRestartGroup.rememberedValue();
                if (z3 || objRememberedValue3 == Composer.Companion.getEmpty()) {
                    objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
                }
                mutableState3 = (MutableState) objRememberedValue3;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(-1746271574);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                if ((3670016 & i3) != 1048576 || ((2097152 & i3) != 0 && composerStartRestartGroup.changed(statusCallBack2))) {
                    z4 = true;
                } else {
                    z4 = false;
                }
                boolean z13 = z4;
                if ((458752 & i3) == 131072) {
                    z5 = true;
                } else {
                    z5 = false;
                }
                boolean z14 = z13 | z5;
                if ((234881024 & i3) == 67108864) {
                    z6 = true;
                } else {
                    z6 = false;
                }
                z7 = z14 | z6;
                objRememberedValue4 = composerStartRestartGroup.rememberedValue();
                if (z7 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                    objRememberedValue4 = new PdfRendererView.StatusCallBack() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1
                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onError(Throwable error) {
                            Intrinsics.checkNotNullParameter(error, "error");
                            PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                            if (statusCallBack5 != null) {
                                statusCallBack5.onError(error);
                            }
                        }

                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onPageChanged(int currentPage, int totalPage) {
                            PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                            if (statusCallBack5 != null) {
                                statusCallBack5.onPageChanged(currentPage, totalPage);
                            }
                        }

                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes) {
                            PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                            if (statusCallBack5 != null) {
                                statusCallBack5.onPdfLoadProgress(progress, downloadedBytes, totalBytes);
                            }
                        }

                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onPdfLoadStart() {
                            PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                            if (statusCallBack5 != null) {
                                statusCallBack5.onPdfLoadStart();
                            }
                        }

                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onPdfLoadSuccess(String absolutePath) {
                            Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
                            PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                            if (statusCallBack5 != null) {
                                statusCallBack5.onPdfLoadSuccess(absolutePath);
                            }
                            PdfRendererView pdfRendererView = (PdfRendererView) mutableState.getValue();
                            if (pdfRendererView != null) {
                                Integer num4 = num2;
                                Function1<PdfRendererView, Unit> function4 = function2;
                                if (num4 != null) {
                                    PdfRendererView.jumpToPage$default(pdfRendererView, num4.intValue(), false, 0L, 6, null);
                                }
                                if (function4 != null) {
                                    function4.invoke(pdfRendererView);
                                }
                            }
                        }

                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onPdfRenderStart() {
                            PdfRendererView.StatusCallBack.DefaultImpls.onPdfRenderStart(this);
                        }

                        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                        public void onPdfRenderSuccess() {
                            PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                            if (statusCallBack5 != null) {
                                statusCallBack5.onPdfRenderSuccess();
                            }
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
                }
                pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1 = (PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1) objRememberedValue4;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(-1746271574);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                boolean zChanged3 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
                i15 = i3 & 29360128;
                Integer num4 = num2;
                if (i15 != 8388608 || ((i3 & ArabicShaping.YEHHAMZA_TWOCELL_NEAR) != 0 && composerStartRestartGroup.changedInstance(zoomListener2))) {
                    z8 = true;
                } else {
                    z8 = false;
                }
                z9 = zChanged3 | z8;
                objRememberedValue5 = composerStartRestartGroup.rememberedValue();
                if (z9) {
                    statusCallBack3 = statusCallBack2;
                } else {
                    statusCallBack3 = statusCallBack2;
                    if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                    }
                    Function1 function4 = (Function1) objRememberedValue5;
                    composerStartRestartGroup.endReplaceGroup();
                    composerStartRestartGroup.startReplaceGroup(-1224400529);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                    boolean zChanged4 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
                    if (i15 != 8388608 || ((i3 & ArabicShaping.YEHHAMZA_TWOCELL_NEAR) != 0 && composerStartRestartGroup.changedInstance(zoomListener2))) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    boolean zChanged5 = z10 | zChanged4 | composerStartRestartGroup.changed(mutableState3);
                    if (i14 != 4 || ((i3 & 8) != 0 && composerStartRestartGroup.changedInstance(source))) {
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    boolean zChangedInstance3 = z11 | zChanged5 | composerStartRestartGroup.changedInstance(headerData2) | composerStartRestartGroup.changedInstance(lifecycleOwner3);
                    if ((i3 & 7168) == 2048) {
                        z12 = true;
                    } else {
                        z12 = false;
                    }
                    zChanged2 = zChangedInstance3 | z12 | composerStartRestartGroup.changed(mutableState2);
                    objRememberedValue6 = composerStartRestartGroup.rememberedValue();
                    if (zChanged2 || objRememberedValue6 == Composer.Companion.getEmpty()) {
                        final PdfRendererView.ZoomListener zoomListener4 = zoomListener2;
                        final LifecycleOwner lifecycleOwner5 = lifecycleOwner3;
                        final HeaderData headerData4 = headerData2;
                        objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                            @Override // kotlin.jvm.functions.Function1
                            public final Object invoke(Object obj) {
                                return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener4, source, headerData4, lifecycleOwner5, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                            }
                        };
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    AndroidView_androidKt.AndroidView(function4, modifier2, (Function1) objRememberedValue6, composerStartRestartGroup, i3 & 112, 0);
                    composer2 = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    cacheStrategy4 = cacheStrategy3;
                    lifecycleOwner4 = lifecycleOwner3;
                    modifier3 = modifier2;
                    statusCallBack4 = statusCallBack3;
                    zoomListener3 = zoomListener2;
                    num3 = num4;
                }
                objRememberedValue5 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return PdfRendererComposeKt.PdfRendererViewCompose$lambda$11$lambda$10(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener2, mutableState, (Context) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
                Function1 function5 = (Function1) objRememberedValue5;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(-1224400529);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                boolean zChanged6 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
                if (i15 != 8388608) {
                    z10 = true;
                } else {
                    z10 = true;
                }
                boolean zChanged7 = z10 | zChanged6 | composerStartRestartGroup.changed(mutableState3);
                if (i14 != 4) {
                    z11 = true;
                } else {
                    z11 = true;
                }
                boolean zChangedInstance4 = z11 | zChanged7 | composerStartRestartGroup.changedInstance(headerData2) | composerStartRestartGroup.changedInstance(lifecycleOwner3);
                if ((i3 & 7168) == 2048) {
                    z12 = true;
                } else {
                    z12 = false;
                }
                zChanged2 = zChangedInstance4 | z12 | composerStartRestartGroup.changed(mutableState2);
                objRememberedValue6 = composerStartRestartGroup.rememberedValue();
                if (zChanged2) {
                    final PdfRendererView.ZoomListener zoomListener5 = zoomListener2;
                    final LifecycleOwner lifecycleOwner6 = lifecycleOwner3;
                    final HeaderData headerData5 = headerData2;
                    objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener5, source, headerData5, lifecycleOwner6, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                } else {
                    final PdfRendererView.ZoomListener zoomListener6 = zoomListener2;
                    final LifecycleOwner lifecycleOwner7 = lifecycleOwner3;
                    final HeaderData headerData6 = headerData2;
                    objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener6, source, headerData6, lifecycleOwner7, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                }
                composerStartRestartGroup.endReplaceGroup();
                AndroidView_androidKt.AndroidView(function5, modifier2, (Function1) objRememberedValue6, composerStartRestartGroup, i3 & 112, 0);
                composer2 = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                cacheStrategy4 = cacheStrategy3;
                lifecycleOwner4 = lifecycleOwner3;
                modifier3 = modifier2;
                statusCallBack4 = statusCallBack3;
                zoomListener3 = zoomListener2;
                num3 = num4;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                zoomListener3 = zoomListener;
                composer2 = composerStartRestartGroup;
                num3 = num2;
                modifier3 = modifier2;
                lifecycleOwner4 = lifecycleOwner2;
                cacheStrategy4 = cacheStrategy;
                statusCallBack4 = statusCallBack;
            }
            headerData3 = headerData2;
            function3 = function2;
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda2
                    @Override // kotlin.jvm.functions.Function2
                    public final Object invoke(Object obj, Object obj2) {
                        return PdfRendererComposeKt.PdfRendererViewCompose$lambda$14(source, modifier3, headerData3, cacheStrategy4, lifecycleOwner4, num3, statusCallBack4, zoomListener3, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 48;
        modifier2 = modifier;
        if ((i & 384) == 0) {
            if ((i2 & 4) == 0) {
                headerData2 = headerData;
                if (composerStartRestartGroup.changedInstance(headerData2)) {
                }
                i3 |= i17;
            } else {
                headerData2 = headerData;
            }
            i3 |= i17;
        } else {
            headerData2 = headerData;
        }
        i4 = i2 & 8;
        if (i4 != 0) {
            i3 |= 3072;
        } else if ((i & 3072) == 0) {
            if (cacheStrategy == null) {
                iOrdinal = -1;
            } else {
                iOrdinal = cacheStrategy.ordinal();
            }
            if (composerStartRestartGroup.changed(iOrdinal)) {
                i5 = DateTimePatternGenerator.MATCH_HOUR_FIELD_LENGTH;
            } else {
                i5 = LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY;
            }
            i3 |= i5;
        }
        if ((i & 24576) == 0) {
            if ((i2 & 16) == 0) {
                lifecycleOwner2 = lifecycleOwner;
                if (composerStartRestartGroup.changedInstance(lifecycleOwner2)) {
                }
                i3 |= i18;
            } else {
                lifecycleOwner2 = lifecycleOwner;
            }
            i3 |= i18;
        } else {
            lifecycleOwner2 = lifecycleOwner;
        }
        i6 = i2 & 32;
        if (i6 != 0) {
            i3 |= 196608;
            num2 = num;
        } else {
            num2 = num;
            if ((i & 196608) == 0) {
                if (composerStartRestartGroup.changed(num2)) {
                    i7 = Normalizer.INPUT_IS_FCD;
                } else {
                    i7 = 65536;
                }
                i3 |= i7;
            }
        }
        i8 = i2 & 64;
        i9 = 1572864;
        if (i8 == 0) {
            i3 |= i9;
        } else if ((i & 1572864) == 0) {
            if ((i & ArabicShaping.SEEN_TWOCELL_NEAR) == 0) {
                zChangedInstance = composerStartRestartGroup.changed(statusCallBack);
            } else {
                zChangedInstance = composerStartRestartGroup.changedInstance(statusCallBack);
            }
            if (zChangedInstance) {
                i9 = 1048576;
            } else {
                i9 = ArabicShaping.TASHKEEL_RESIZE;
            }
            i3 |= i9;
        }
        i10 = i2 & 128;
        i11 = 12582912;
        if (i10 == 0) {
            i3 |= i11;
        } else if ((i & 12582912) == 0) {
            if ((i & ArabicShaping.YEHHAMZA_TWOCELL_NEAR) == 0) {
                zChangedInstance2 = composerStartRestartGroup.changed(zoomListener);
            } else {
                zChangedInstance2 = composerStartRestartGroup.changedInstance(zoomListener);
            }
            if (zChangedInstance2) {
                i11 = 8388608;
            } else {
                i11 = 4194304;
            }
            i3 |= i11;
        }
        i12 = i2 & 256;
        if (i12 != 0) {
            i3 |= 100663296;
            function2 = function1;
        } else {
            function2 = function1;
            if ((i & 100663296) == 0) {
                if (composerStartRestartGroup.changedInstance(function2)) {
                    i13 = 67108864;
                } else {
                    i13 = 33554432;
                }
                i3 |= i13;
            }
        }
        if ((i3 & 38347923) == 38347922) {
            composerStartRestartGroup.startDefaults();
            ComposerKt.sourceInformation(composerStartRestartGroup, "27@1081L7");
            if ((i & 1) != 0) {
                if (i16 != 0) {
                    modifier2 = (Modifier) Modifier.Companion;
                }
                if ((i2 & 4) != 0) {
                    i3 &= -897;
                    headerData2 = new HeaderData(null, 1, null);
                }
                if (i4 != 0) {
                    cacheStrategy2 = CacheStrategy.MAXIMIZE_PERFORMANCE;
                } else {
                    cacheStrategy2 = cacheStrategy;
                }
                if ((i2 & 16) != 0) {
                    CompositionLocal localLifecycleOwner2 = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume3 = composerStartRestartGroup.consume(localLifecycleOwner2);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    lifecycleOwner3 = (LifecycleOwner) objConsume3;
                    i3 &= -57345;
                } else {
                    lifecycleOwner3 = lifecycleOwner2;
                }
                if (i6 != 0) {
                    num2 = null;
                }
                if (i8 != 0) {
                    statusCallBack2 = null;
                } else {
                    statusCallBack2 = statusCallBack;
                }
                if (i10 != 0) {
                    zoomListener2 = null;
                } else {
                    zoomListener2 = zoomListener;
                }
                if (i12 != 0) {
                    function2 = null;
                }
            } else {
                if (i16 != 0) {
                    modifier2 = (Modifier) Modifier.Companion;
                }
                if ((i2 & 4) != 0) {
                    i3 &= -897;
                    headerData2 = new HeaderData(null, 1, null);
                }
                if (i4 != 0) {
                    cacheStrategy2 = CacheStrategy.MAXIMIZE_PERFORMANCE;
                } else {
                    cacheStrategy2 = cacheStrategy;
                }
                if ((i2 & 16) != 0) {
                    CompositionLocal localLifecycleOwner3 = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume4 = composerStartRestartGroup.consume(localLifecycleOwner3);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    lifecycleOwner3 = (LifecycleOwner) objConsume4;
                    i3 &= -57345;
                } else {
                    lifecycleOwner3 = lifecycleOwner2;
                }
                if (i6 != 0) {
                    num2 = null;
                }
                if (i8 != 0) {
                    statusCallBack2 = null;
                } else {
                    statusCallBack2 = statusCallBack;
                }
                if (i10 != 0) {
                    zoomListener2 = null;
                } else {
                    zoomListener2 = zoomListener;
                }
                if (i12 != 0) {
                    function2 = null;
                }
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-502458047, i3, -1, "com.rajat.pdfviewer.compose.PdfRendererViewCompose (PdfRendererCompose.kt:32)");
            }
            CompositionLocal localContext2 = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume5 = composerStartRestartGroup.consume(localContext2);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            context = (Context) objConsume5;
            composerStartRestartGroup.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            cacheStrategy3 = cacheStrategy2;
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            mutableState = (MutableState) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            i14 = i3 & 14;
            if (i14 != 4) {
                z = true;
            } else {
                z = true;
            }
            objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (z) {
                MutableState mutableStateMutableStateOf$default2 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default2);
                objRememberedValue2 = mutableStateMutableStateOf$default2;
            } else {
                MutableState mutableStateMutableStateOf$default3 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default3);
                objRememberedValue2 = mutableStateMutableStateOf$default3;
            }
            mutableState2 = (MutableState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            if (i14 != 4) {
                z2 = true;
            } else {
                z2 = true;
            }
            zChanged = z2 | composerStartRestartGroup.changed(mutableState2) | composerStartRestartGroup.changedInstance(context);
            pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChanged) {
                pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = new PdfRendererComposeKt$PdfRendererViewCompose$1$1(source, context, mutableState2, null);
                composerStartRestartGroup.updateRememberedValue(pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue);
            } else {
                pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = new PdfRendererComposeKt$PdfRendererViewCompose$1$1(source, context, mutableState2, null);
                composerStartRestartGroup.updateRememberedValue(pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(source, (Function2) pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue, composerStartRestartGroup, i14);
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            if (i14 != 4) {
                z3 = true;
            } else {
                z3 = true;
            }
            objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (z3) {
                objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            } else {
                objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            mutableState3 = (MutableState) objRememberedValue3;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            if ((3670016 & i3) != 1048576) {
                z4 = true;
            } else {
                z4 = true;
            }
            boolean z15 = z4;
            if ((458752 & i3) == 131072) {
                z5 = true;
            } else {
                z5 = false;
            }
            boolean z16 = z15 | z5;
            if ((234881024 & i3) == 67108864) {
                z6 = true;
            } else {
                z6 = false;
            }
            z7 = z16 | z6;
            objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (z7) {
                objRememberedValue4 = new PdfRendererView.StatusCallBack() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1
                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onError(Throwable error) {
                        Intrinsics.checkNotNullParameter(error, "error");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onError(error);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPageChanged(int currentPage, int totalPage) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPageChanged(currentPage, totalPage);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadProgress(progress, downloadedBytes, totalBytes);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadStart() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadStart();
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadSuccess(String absolutePath) {
                        Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadSuccess(absolutePath);
                        }
                        PdfRendererView pdfRendererView = (PdfRendererView) mutableState.getValue();
                        if (pdfRendererView != null) {
                            Integer num5 = num2;
                            Function1<PdfRendererView, Unit> function6 = function2;
                            if (num5 != null) {
                                PdfRendererView.jumpToPage$default(pdfRendererView, num5.intValue(), false, 0L, 6, null);
                            }
                            if (function6 != null) {
                                function6.invoke(pdfRendererView);
                            }
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderStart() {
                        PdfRendererView.StatusCallBack.DefaultImpls.onPdfRenderStart(this);
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderSuccess() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfRenderSuccess();
                        }
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            } else {
                objRememberedValue4 = new PdfRendererView.StatusCallBack() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1
                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onError(Throwable error) {
                        Intrinsics.checkNotNullParameter(error, "error");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onError(error);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPageChanged(int currentPage, int totalPage) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPageChanged(currentPage, totalPage);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadProgress(progress, downloadedBytes, totalBytes);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadStart() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadStart();
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadSuccess(String absolutePath) {
                        Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadSuccess(absolutePath);
                        }
                        PdfRendererView pdfRendererView = (PdfRendererView) mutableState.getValue();
                        if (pdfRendererView != null) {
                            Integer num5 = num2;
                            Function1<PdfRendererView, Unit> function6 = function2;
                            if (num5 != null) {
                                PdfRendererView.jumpToPage$default(pdfRendererView, num5.intValue(), false, 0L, 6, null);
                            }
                            if (function6 != null) {
                                function6.invoke(pdfRendererView);
                            }
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderStart() {
                        PdfRendererView.StatusCallBack.DefaultImpls.onPdfRenderStart(this);
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderSuccess() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfRenderSuccess();
                        }
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1 = (PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1) objRememberedValue4;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            boolean zChanged8 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
            i15 = i3 & 29360128;
            Integer num5 = num2;
            if (i15 != 8388608) {
                z8 = true;
            } else {
                z8 = true;
            }
            z9 = zChanged8 | z8;
            objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (z9) {
                statusCallBack3 = statusCallBack2;
                if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                }
                Function1 function6 = (Function1) objRememberedValue5;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(-1224400529);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                boolean zChanged9 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
                if (i15 != 8388608) {
                    z10 = true;
                } else {
                    z10 = true;
                }
                boolean zChanged10 = z10 | zChanged9 | composerStartRestartGroup.changed(mutableState3);
                if (i14 != 4) {
                    z11 = true;
                } else {
                    z11 = true;
                }
                boolean zChangedInstance5 = z11 | zChanged10 | composerStartRestartGroup.changedInstance(headerData2) | composerStartRestartGroup.changedInstance(lifecycleOwner3);
                if ((i3 & 7168) == 2048) {
                    z12 = true;
                } else {
                    z12 = false;
                }
                zChanged2 = zChangedInstance5 | z12 | composerStartRestartGroup.changed(mutableState2);
                objRememberedValue6 = composerStartRestartGroup.rememberedValue();
                if (zChanged2) {
                    final PdfRendererView.ZoomListener zoomListener7 = zoomListener2;
                    final LifecycleOwner lifecycleOwner8 = lifecycleOwner3;
                    final HeaderData headerData7 = headerData2;
                    objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener7, source, headerData7, lifecycleOwner8, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                } else {
                    final PdfRendererView.ZoomListener zoomListener8 = zoomListener2;
                    final LifecycleOwner lifecycleOwner9 = lifecycleOwner3;
                    final HeaderData headerData8 = headerData2;
                    objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener8, source, headerData8, lifecycleOwner9, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                }
                composerStartRestartGroup.endReplaceGroup();
                AndroidView_androidKt.AndroidView(function6, modifier2, (Function1) objRememberedValue6, composerStartRestartGroup, i3 & 112, 0);
                composer2 = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                cacheStrategy4 = cacheStrategy3;
                lifecycleOwner4 = lifecycleOwner3;
                modifier3 = modifier2;
                statusCallBack4 = statusCallBack3;
                zoomListener3 = zoomListener2;
                num3 = num5;
            } else {
                statusCallBack3 = statusCallBack2;
            }
            objRememberedValue5 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return PdfRendererComposeKt.PdfRendererViewCompose$lambda$11$lambda$10(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener2, mutableState, (Context) obj);
                }
            };
            composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
            Function1 function7 = (Function1) objRememberedValue5;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            boolean zChanged11 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
            if (i15 != 8388608) {
                z10 = true;
            } else {
                z10 = true;
            }
            boolean zChanged12 = z10 | zChanged11 | composerStartRestartGroup.changed(mutableState3);
            if (i14 != 4) {
                z11 = true;
            } else {
                z11 = true;
            }
            boolean zChangedInstance6 = z11 | zChanged12 | composerStartRestartGroup.changedInstance(headerData2) | composerStartRestartGroup.changedInstance(lifecycleOwner3);
            if ((i3 & 7168) == 2048) {
                z12 = true;
            } else {
                z12 = false;
            }
            zChanged2 = zChangedInstance6 | z12 | composerStartRestartGroup.changed(mutableState2);
            objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (zChanged2) {
                final PdfRendererView.ZoomListener zoomListener9 = zoomListener2;
                final LifecycleOwner lifecycleOwner10 = lifecycleOwner3;
                final HeaderData headerData9 = headerData2;
                objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener9, source, headerData9, lifecycleOwner10, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            } else {
                final PdfRendererView.ZoomListener zoomListener10 = zoomListener2;
                final LifecycleOwner lifecycleOwner11 = lifecycleOwner3;
                final HeaderData headerData10 = headerData2;
                objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener10, source, headerData10, lifecycleOwner11, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            }
            composerStartRestartGroup.endReplaceGroup();
            AndroidView_androidKt.AndroidView(function7, modifier2, (Function1) objRememberedValue6, composerStartRestartGroup, i3 & 112, 0);
            composer2 = composerStartRestartGroup;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            cacheStrategy4 = cacheStrategy3;
            lifecycleOwner4 = lifecycleOwner3;
            modifier3 = modifier2;
            statusCallBack4 = statusCallBack3;
            zoomListener3 = zoomListener2;
            num3 = num5;
        } else {
            composerStartRestartGroup.startDefaults();
            ComposerKt.sourceInformation(composerStartRestartGroup, "27@1081L7");
            if ((i & 1) != 0) {
                if (i16 != 0) {
                    modifier2 = (Modifier) Modifier.Companion;
                }
                if ((i2 & 4) != 0) {
                    i3 &= -897;
                    headerData2 = new HeaderData(null, 1, null);
                }
                if (i4 != 0) {
                    cacheStrategy2 = CacheStrategy.MAXIMIZE_PERFORMANCE;
                } else {
                    cacheStrategy2 = cacheStrategy;
                }
                if ((i2 & 16) != 0) {
                    CompositionLocal localLifecycleOwner4 = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume6 = composerStartRestartGroup.consume(localLifecycleOwner4);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    lifecycleOwner3 = (LifecycleOwner) objConsume6;
                    i3 &= -57345;
                } else {
                    lifecycleOwner3 = lifecycleOwner2;
                }
                if (i6 != 0) {
                    num2 = null;
                }
                if (i8 != 0) {
                    statusCallBack2 = null;
                } else {
                    statusCallBack2 = statusCallBack;
                }
                if (i10 != 0) {
                    zoomListener2 = null;
                } else {
                    zoomListener2 = zoomListener;
                }
                if (i12 != 0) {
                    function2 = null;
                }
            } else {
                if (i16 != 0) {
                    modifier2 = (Modifier) Modifier.Companion;
                }
                if ((i2 & 4) != 0) {
                    i3 &= -897;
                    headerData2 = new HeaderData(null, 1, null);
                }
                if (i4 != 0) {
                    cacheStrategy2 = CacheStrategy.MAXIMIZE_PERFORMANCE;
                } else {
                    cacheStrategy2 = cacheStrategy;
                }
                if ((i2 & 16) != 0) {
                    CompositionLocal localLifecycleOwner5 = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume7 = composerStartRestartGroup.consume(localLifecycleOwner5);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    lifecycleOwner3 = (LifecycleOwner) objConsume7;
                    i3 &= -57345;
                } else {
                    lifecycleOwner3 = lifecycleOwner2;
                }
                if (i6 != 0) {
                    num2 = null;
                }
                if (i8 != 0) {
                    statusCallBack2 = null;
                } else {
                    statusCallBack2 = statusCallBack;
                }
                if (i10 != 0) {
                    zoomListener2 = null;
                } else {
                    zoomListener2 = zoomListener;
                }
                if (i12 != 0) {
                    function2 = null;
                }
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-502458047, i3, -1, "com.rajat.pdfviewer.compose.PdfRendererViewCompose (PdfRendererCompose.kt:32)");
            }
            CompositionLocal localContext3 = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume8 = composerStartRestartGroup.consume(localContext3);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            context = (Context) objConsume8;
            composerStartRestartGroup.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            cacheStrategy3 = cacheStrategy2;
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            mutableState = (MutableState) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            i14 = i3 & 14;
            if (i14 != 4) {
                z = true;
            } else {
                z = true;
            }
            objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (z) {
                MutableState mutableStateMutableStateOf$default4 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default4);
                objRememberedValue2 = mutableStateMutableStateOf$default4;
            } else {
                MutableState mutableStateMutableStateOf$default5 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default5);
                objRememberedValue2 = mutableStateMutableStateOf$default5;
            }
            mutableState2 = (MutableState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            if (i14 != 4) {
                z2 = true;
            } else {
                z2 = true;
            }
            zChanged = z2 | composerStartRestartGroup.changed(mutableState2) | composerStartRestartGroup.changedInstance(context);
            pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChanged) {
                pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = new PdfRendererComposeKt$PdfRendererViewCompose$1$1(source, context, mutableState2, null);
                composerStartRestartGroup.updateRememberedValue(pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue);
            } else {
                pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue = new PdfRendererComposeKt$PdfRendererViewCompose$1$1(source, context, mutableState2, null);
                composerStartRestartGroup.updateRememberedValue(pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(source, (Function2) pdfRendererComposeKt$PdfRendererViewCompose$1$1RememberedValue, composerStartRestartGroup, i14);
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            if (i14 != 4) {
                z3 = true;
            } else {
                z3 = true;
            }
            objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (z3) {
                objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            } else {
                objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            mutableState3 = (MutableState) objRememberedValue3;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            if ((3670016 & i3) != 1048576) {
                z4 = true;
            } else {
                z4 = true;
            }
            boolean z17 = z4;
            if ((458752 & i3) == 131072) {
                z5 = true;
            } else {
                z5 = false;
            }
            boolean z18 = z17 | z5;
            if ((234881024 & i3) == 67108864) {
                z6 = true;
            } else {
                z6 = false;
            }
            z7 = z18 | z6;
            objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (z7) {
                objRememberedValue4 = new PdfRendererView.StatusCallBack() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1
                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onError(Throwable error) {
                        Intrinsics.checkNotNullParameter(error, "error");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onError(error);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPageChanged(int currentPage, int totalPage) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPageChanged(currentPage, totalPage);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadProgress(progress, downloadedBytes, totalBytes);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadStart() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadStart();
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadSuccess(String absolutePath) {
                        Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadSuccess(absolutePath);
                        }
                        PdfRendererView pdfRendererView = (PdfRendererView) mutableState.getValue();
                        if (pdfRendererView != null) {
                            Integer num6 = num2;
                            Function1<PdfRendererView, Unit> function8 = function2;
                            if (num6 != null) {
                                PdfRendererView.jumpToPage$default(pdfRendererView, num6.intValue(), false, 0L, 6, null);
                            }
                            if (function8 != null) {
                                function8.invoke(pdfRendererView);
                            }
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderStart() {
                        PdfRendererView.StatusCallBack.DefaultImpls.onPdfRenderStart(this);
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderSuccess() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfRenderSuccess();
                        }
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            } else {
                objRememberedValue4 = new PdfRendererView.StatusCallBack() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1
                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onError(Throwable error) {
                        Intrinsics.checkNotNullParameter(error, "error");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onError(error);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPageChanged(int currentPage, int totalPage) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPageChanged(currentPage, totalPage);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes) {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadProgress(progress, downloadedBytes, totalBytes);
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadStart() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadStart();
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfLoadSuccess(String absolutePath) {
                        Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfLoadSuccess(absolutePath);
                        }
                        PdfRendererView pdfRendererView = (PdfRendererView) mutableState.getValue();
                        if (pdfRendererView != null) {
                            Integer num6 = num2;
                            Function1<PdfRendererView, Unit> function8 = function2;
                            if (num6 != null) {
                                PdfRendererView.jumpToPage$default(pdfRendererView, num6.intValue(), false, 0L, 6, null);
                            }
                            if (function8 != null) {
                                function8.invoke(pdfRendererView);
                            }
                        }
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderStart() {
                        PdfRendererView.StatusCallBack.DefaultImpls.onPdfRenderStart(this);
                    }

                    @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
                    public void onPdfRenderSuccess() {
                        PdfRendererView.StatusCallBack statusCallBack5 = statusCallBack2;
                        if (statusCallBack5 != null) {
                            statusCallBack5.onPdfRenderSuccess();
                        }
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1 = (PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1) objRememberedValue4;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            boolean zChanged13 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
            i15 = i3 & 29360128;
            Integer num6 = num2;
            if (i15 != 8388608) {
                z8 = true;
            } else {
                z8 = true;
            }
            z9 = zChanged13 | z8;
            objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (z9) {
                statusCallBack3 = statusCallBack2;
                if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                }
                Function1 function8 = (Function1) objRememberedValue5;
                composerStartRestartGroup.endReplaceGroup();
                composerStartRestartGroup.startReplaceGroup(-1224400529);
                ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
                boolean zChanged14 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
                if (i15 != 8388608) {
                    z10 = true;
                } else {
                    z10 = true;
                }
                boolean zChanged15 = z10 | zChanged14 | composerStartRestartGroup.changed(mutableState3);
                if (i14 != 4) {
                    z11 = true;
                } else {
                    z11 = true;
                }
                boolean zChangedInstance7 = z11 | zChanged15 | composerStartRestartGroup.changedInstance(headerData2) | composerStartRestartGroup.changedInstance(lifecycleOwner3);
                if ((i3 & 7168) == 2048) {
                    z12 = true;
                } else {
                    z12 = false;
                }
                zChanged2 = zChangedInstance7 | z12 | composerStartRestartGroup.changed(mutableState2);
                objRememberedValue6 = composerStartRestartGroup.rememberedValue();
                if (zChanged2) {
                    final PdfRendererView.ZoomListener zoomListener11 = zoomListener2;
                    final LifecycleOwner lifecycleOwner12 = lifecycleOwner3;
                    final HeaderData headerData11 = headerData2;
                    objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener11, source, headerData11, lifecycleOwner12, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                } else {
                    final PdfRendererView.ZoomListener zoomListener12 = zoomListener2;
                    final LifecycleOwner lifecycleOwner13 = lifecycleOwner3;
                    final HeaderData headerData12 = headerData2;
                    objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                        @Override // kotlin.jvm.functions.Function1
                        public final Object invoke(Object obj) {
                            return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener12, source, headerData12, lifecycleOwner13, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                }
                composerStartRestartGroup.endReplaceGroup();
                AndroidView_androidKt.AndroidView(function8, modifier2, (Function1) objRememberedValue6, composerStartRestartGroup, i3 & 112, 0);
                composer2 = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                cacheStrategy4 = cacheStrategy3;
                lifecycleOwner4 = lifecycleOwner3;
                modifier3 = modifier2;
                statusCallBack4 = statusCallBack3;
                zoomListener3 = zoomListener2;
                num3 = num6;
            } else {
                statusCallBack3 = statusCallBack2;
            }
            objRememberedValue5 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return PdfRendererComposeKt.PdfRendererViewCompose$lambda$11$lambda$10(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener2, mutableState, (Context) obj);
                }
            };
            composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
            Function1 function9 = (Function1) objRememberedValue5;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PdfRendererCompose.kt#9igjgp");
            boolean zChanged16 = composerStartRestartGroup.changed(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
            if (i15 != 8388608) {
                z10 = true;
            } else {
                z10 = true;
            }
            boolean zChanged17 = z10 | zChanged16 | composerStartRestartGroup.changed(mutableState3);
            if (i14 != 4) {
                z11 = true;
            } else {
                z11 = true;
            }
            boolean zChangedInstance8 = z11 | zChanged17 | composerStartRestartGroup.changedInstance(headerData2) | composerStartRestartGroup.changedInstance(lifecycleOwner3);
            if ((i3 & 7168) == 2048) {
                z12 = true;
            } else {
                z12 = false;
            }
            zChanged2 = zChangedInstance8 | z12 | composerStartRestartGroup.changed(mutableState2);
            objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (zChanged2) {
                final PdfRendererView.ZoomListener zoomListener13 = zoomListener2;
                final LifecycleOwner lifecycleOwner14 = lifecycleOwner3;
                final HeaderData headerData13 = headerData2;
                objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener13, source, headerData13, lifecycleOwner14, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            } else {
                final PdfRendererView.ZoomListener zoomListener14 = zoomListener2;
                final LifecycleOwner lifecycleOwner15 = lifecycleOwner3;
                final HeaderData headerData14 = headerData2;
                objRememberedValue6 = new Function1() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return PdfRendererComposeKt.PdfRendererViewCompose$lambda$13$lambda$12(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, zoomListener14, source, headerData14, lifecycleOwner15, cacheStrategy3, mutableState3, mutableState2, (PdfRendererView) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            }
            composerStartRestartGroup.endReplaceGroup();
            AndroidView_androidKt.AndroidView(function9, modifier2, (Function1) objRememberedValue6, composerStartRestartGroup, i3 & 112, 0);
            composer2 = composerStartRestartGroup;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            cacheStrategy4 = cacheStrategy3;
            lifecycleOwner4 = lifecycleOwner3;
            modifier3 = modifier2;
            statusCallBack4 = statusCallBack3;
            zoomListener3 = zoomListener2;
            num3 = num6;
        }
        headerData3 = headerData2;
        function3 = function2;
        scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.rajat.pdfviewer.compose.PdfRendererComposeKt$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return PdfRendererComposeKt.PdfRendererViewCompose$lambda$14(source, modifier3, headerData3, cacheStrategy4, lifecycleOwner4, num3, statusCallBack4, zoomListener3, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PdfRendererView PdfRendererViewCompose$lambda$11$lambda$10(PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1 pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, PdfRendererView.ZoomListener zoomListener, MutableState mutableState, Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        PdfRendererView pdfRendererView = new PdfRendererView(ctx, null, 0, 6, null);
        pdfRendererView.setStatusListener(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
        pdfRendererView.setZoomListener(zoomListener);
        mutableState.setValue(pdfRendererView);
        return pdfRendererView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PdfRendererViewCompose$lambda$13$lambda$12(PdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1 pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1, PdfRendererView.ZoomListener zoomListener, PdfSource pdfSource, HeaderData headerData, LifecycleOwner lifecycleOwner, CacheStrategy cacheStrategy, MutableState mutableState, MutableState mutableState2, PdfRendererView view) {
        Intrinsics.checkNotNullParameter(view, "view");
        view.setStatusListener(pdfRendererComposeKt$PdfRendererViewCompose$combinedCallback$1$1);
        view.setZoomListener(zoomListener);
        if (!PdfRendererViewCompose$lambda$6(mutableState)) {
            if (pdfSource instanceof PdfSource.Remote) {
                view.initWithUrl(((PdfSource.Remote) pdfSource).getUrl(), headerData, LifecycleOwnerKt.getLifecycleScope(lifecycleOwner), lifecycleOwner.getLifecycle(), cacheStrategy);
                PdfRendererViewCompose$lambda$7(mutableState, true);
            } else if (pdfSource instanceof PdfSource.LocalFile) {
                view.initWithFile(((PdfSource.LocalFile) pdfSource).getFile(), cacheStrategy);
                PdfRendererViewCompose$lambda$7(mutableState, true);
            } else if (pdfSource instanceof PdfSource.LocalUri) {
                view.initWithUri(((PdfSource.LocalUri) pdfSource).getUri());
                PdfRendererViewCompose$lambda$7(mutableState, true);
            } else if ((pdfSource instanceof PdfSource.PdfSourceFromAsset) && PdfRendererViewCompose$lambda$2(mutableState2) != null) {
                File filePdfRendererViewCompose$lambda$2 = PdfRendererViewCompose$lambda$2(mutableState2);
                Intrinsics.checkNotNull(filePdfRendererViewCompose$lambda$2);
                view.initWithFile(filePdfRendererViewCompose$lambda$2, cacheStrategy);
                PdfRendererViewCompose$lambda$7(mutableState, true);
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PdfRendererViewCompose$lambda$14(PdfSource pdfSource, Modifier modifier, HeaderData headerData, CacheStrategy cacheStrategy, LifecycleOwner lifecycleOwner, Integer num, PdfRendererView.StatusCallBack statusCallBack, PdfRendererView.ZoomListener zoomListener, Function1 function1, int i, int i2, Composer composer, int i3) {
        PdfRendererViewCompose(pdfSource, modifier, headerData, cacheStrategy, lifecycleOwner, num, statusCallBack, zoomListener, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    private static final File PdfRendererViewCompose$lambda$2(MutableState<File> mutableState) {
        return (File) ((State) mutableState).getValue();
    }

    private static final boolean PdfRendererViewCompose$lambda$6(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    private static final void PdfRendererViewCompose$lambda$7(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }
}
