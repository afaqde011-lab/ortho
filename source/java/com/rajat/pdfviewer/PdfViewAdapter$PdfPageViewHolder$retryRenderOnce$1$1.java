package com.rajat.pdfviewer;

import android.graphics.Bitmap;
import android.util.Log;
import android.widget.ImageView;
import com.rajat.pdfviewer.util.CommonUtils;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PdfViewAdapter.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfViewAdapter$PdfPageViewHolder$retryRenderOnce$1$1", f = "PdfViewAdapter.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class PdfViewAdapter$PdfPageViewHolder$retryRenderOnce$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Bitmap $rendered;
    final /* synthetic */ Bitmap $retryBitmap;
    final /* synthetic */ int $retryPageNo;
    final /* synthetic */ boolean $success;
    int label;
    final /* synthetic */ PdfViewAdapter.PdfPageViewHolder this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfViewAdapter$PdfPageViewHolder$retryRenderOnce$1$1(boolean z, int i, PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder, Bitmap bitmap, Bitmap bitmap2, Continuation<? super PdfViewAdapter$PdfPageViewHolder$retryRenderOnce$1$1> continuation) {
        super(2, continuation);
        this.$success = z;
        this.$retryPageNo = i;
        this.this$0 = pdfPageViewHolder;
        this.$rendered = bitmap;
        this.$retryBitmap = bitmap2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfViewAdapter$PdfPageViewHolder$retryRenderOnce$1$1(this.$success, this.$retryPageNo, this.this$0, this.$rendered, this.$retryBitmap, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfViewAdapter$PdfPageViewHolder$retryRenderOnce$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (this.$success && this.$retryPageNo == this.this$0.currentBoundPage && !this.this$0.hasRealBitmap) {
            if (this.this$0.DEBUG_LOGS_ENABLED) {
                Log.d("PdfViewAdapter", "🔁 Retry success for page " + this.$retryPageNo);
            }
            ImageView imageView = this.this$0.itemBinding.pageView;
            Bitmap bitmap = this.$rendered;
            if (bitmap == null) {
                bitmap = this.$retryBitmap;
            }
            imageView.setImageBitmap(bitmap);
            this.this$0.hasRealBitmap = true;
            PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder = this.this$0;
            ImageView pageView = pdfPageViewHolder.itemBinding.pageView;
            Intrinsics.checkNotNullExpressionValue(pageView, "pageView");
            pdfPageViewHolder.applyFadeInAnimation(pageView);
            this.this$0.itemBinding.pageLoadingLayout.pdfViewPageLoadingProgress.setVisibility(8);
        } else {
            CommonUtils.Companion.BitmapPool.INSTANCE.recycleBitmap(this.$retryBitmap);
        }
        return Unit.INSTANCE;
    }
}
