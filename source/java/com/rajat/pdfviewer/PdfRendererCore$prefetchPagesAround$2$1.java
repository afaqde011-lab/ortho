package com.rajat.pdfviewer;

import android.graphics.Bitmap;
import android.graphics.pdf.PdfRenderer;
import android.util.Size;
import com.rajat.pdfviewer.util.CommonUtils;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PdfRendererCore.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$prefetchPagesAround$2$1", f = "PdfRendererCore.kt", i = {}, l = {193}, m = "invokeSuspend", n = {}, s = {})
final class PdfRendererCore$prefetchPagesAround$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ int $fallbackHeight;
    final /* synthetic */ int $fallbackWidth;
    final /* synthetic */ int $pageNo;
    int label;
    final /* synthetic */ PdfRendererCore this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfRendererCore$prefetchPagesAround$2$1(PdfRendererCore pdfRendererCore, int i, int i2, int i3, Continuation<? super PdfRendererCore$prefetchPagesAround$2$1> continuation) {
        super(2, continuation);
        this.this$0 = pdfRendererCore;
        this.$pageNo = i;
        this.$fallbackWidth = i2;
        this.$fallbackHeight = i3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Size invokeSuspend$lambda$0(PdfRenderer.Page page) {
        return new Size(page.getWidth(), page.getHeight());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$1(Bitmap bitmap, boolean z, int i, Bitmap bitmap2) {
        if (!z) {
            CommonUtils.Companion.BitmapPool.INSTANCE.recycleBitmap(bitmap);
        }
        return Unit.INSTANCE;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfRendererCore$prefetchPagesAround$2$1(this.this$0, this.$pageNo, this.$fallbackWidth, this.$fallbackHeight, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfRendererCore$prefetchPagesAround$2$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = this.this$0.withPdfPage(this.$pageNo, new Function1() { // from class: com.rajat.pdfviewer.PdfRendererCore$prefetchPagesAround$2$1$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj2) {
                    return PdfRendererCore$prefetchPagesAround$2$1.invokeSuspend$lambda$0((PdfRenderer.Page) obj2);
                }
            }, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        Size size = (Size) obj;
        if (size == null) {
            size = new Size(this.$fallbackWidth, this.$fallbackHeight);
        }
        final Bitmap bitmap$default = CommonUtils.Companion.BitmapPool.getBitmap$default(CommonUtils.Companion.BitmapPool.INSTANCE, this.$fallbackWidth, Math.max(1, (int) (this.$fallbackWidth / (size.getWidth() / size.getHeight()))), null, 4, null);
        this.this$0.renderPage(this.$pageNo, bitmap$default, new Function3() { // from class: com.rajat.pdfviewer.PdfRendererCore$prefetchPagesAround$2$1$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function3
            public final Object invoke(Object obj2, Object obj3, Object obj4) {
                return PdfRendererCore$prefetchPagesAround$2$1.invokeSuspend$lambda$1(bitmap$default, ((Boolean) obj2).booleanValue(), ((Integer) obj3).intValue(), (Bitmap) obj4);
            }
        });
        return Unit.INSTANCE;
    }
}
