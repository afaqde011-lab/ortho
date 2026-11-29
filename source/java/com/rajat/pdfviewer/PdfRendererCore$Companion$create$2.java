package com.rajat.pdfviewer;

import android.content.Context;
import android.graphics.pdf.PdfRenderer;
import android.os.ParcelFileDescriptor;
import com.rajat.pdfviewer.util.CacheManager;
import com.rajat.pdfviewer.util.CacheStrategy;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PdfRendererCore.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/rajat/pdfviewer/PdfRendererCore;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$Companion$create$2", f = "PdfRendererCore.kt", i = {0}, l = {55}, m = "invokeSuspend", n = {"pdfRenderer"}, s = {"L$0"})
final class PdfRendererCore$Companion$create$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super PdfRendererCore>, Object> {
    final /* synthetic */ String $cacheIdentifier;
    final /* synthetic */ CacheStrategy $cacheStrategy;
    final /* synthetic */ Context $context;
    final /* synthetic */ ParcelFileDescriptor $fileDescriptor;
    Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfRendererCore$Companion$create$2(ParcelFileDescriptor parcelFileDescriptor, Context context, String str, CacheStrategy cacheStrategy, Continuation<? super PdfRendererCore$Companion$create$2> continuation) {
        super(2, continuation);
        this.$fileDescriptor = parcelFileDescriptor;
        this.$context = context;
        this.$cacheIdentifier = str;
        this.$cacheStrategy = cacheStrategy;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfRendererCore$Companion$create$2(this.$fileDescriptor, this.$context, this.$cacheIdentifier, this.$cacheStrategy, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super PdfRendererCore> continuation) {
        return ((PdfRendererCore$Companion$create$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        PdfRenderer pdfRenderer;
        CacheManager cacheManager;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            pdfRenderer = new PdfRenderer(this.$fileDescriptor);
            CacheManager cacheManager2 = new CacheManager(this.$context, this.$cacheIdentifier, this.$cacheStrategy);
            this.L$0 = pdfRenderer;
            this.L$1 = cacheManager2;
            this.label = 1;
            if (cacheManager2.initialize(this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            cacheManager = cacheManager2;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cacheManager = (CacheManager) this.L$1;
            pdfRenderer = (PdfRenderer) this.L$0;
            ResultKt.throwOnFailure(obj);
        }
        PdfRendererCore pdfRendererCore = new PdfRendererCore(this.$fileDescriptor, cacheManager, pdfRenderer, null);
        pdfRendererCore.preloadPageDimensions();
        return pdfRendererCore;
    }
}
