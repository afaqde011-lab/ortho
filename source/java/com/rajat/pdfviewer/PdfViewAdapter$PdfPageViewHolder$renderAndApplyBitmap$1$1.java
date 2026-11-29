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
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PdfViewAdapter.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfViewAdapter$PdfPageViewHolder$renderAndApplyBitmap$1$1", f = "PdfViewAdapter.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class PdfViewAdapter$PdfPageViewHolder$renderAndApplyBitmap$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Bitmap $bitmap;
    final /* synthetic */ int $height;
    final /* synthetic */ int $page;
    final /* synthetic */ int $pageNo;
    final /* synthetic */ Bitmap $rendered;
    final /* synthetic */ boolean $success;
    final /* synthetic */ int $width;
    int label;
    final /* synthetic */ PdfViewAdapter.PdfPageViewHolder this$0;
    final /* synthetic */ PdfViewAdapter this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfViewAdapter$PdfPageViewHolder$renderAndApplyBitmap$1$1(boolean z, PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder, int i, Bitmap bitmap, Bitmap bitmap2, PdfViewAdapter pdfViewAdapter, int i2, int i3, int i4, Continuation<? super PdfViewAdapter$PdfPageViewHolder$renderAndApplyBitmap$1$1> continuation) {
        super(2, continuation);
        this.$success = z;
        this.this$0 = pdfPageViewHolder;
        this.$pageNo = i;
        this.$rendered = bitmap;
        this.$bitmap = bitmap2;
        this.this$1 = pdfViewAdapter;
        this.$width = i2;
        this.$page = i3;
        this.$height = i4;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfViewAdapter$PdfPageViewHolder$renderAndApplyBitmap$1$1(this.$success, this.this$0, this.$pageNo, this.$rendered, this.$bitmap, this.this$1, this.$width, this.$page, this.$height, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfViewAdapter$PdfPageViewHolder$renderAndApplyBitmap$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (this.$success && this.this$0.currentBoundPage == this.$pageNo) {
            if (this.this$0.DEBUG_LOGS_ENABLED) {
                Log.d("PdfViewAdapter", "✅ Render complete for page " + this.$pageNo);
            }
            ImageView imageView = this.this$0.itemBinding.pageView;
            Bitmap bitmap = this.$rendered;
            if (bitmap == null) {
                bitmap = this.$bitmap;
            }
            imageView.setImageBitmap(bitmap);
            this.this$0.hasRealBitmap = true;
            PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder = this.this$0;
            ImageView pageView = pdfPageViewHolder.itemBinding.pageView;
            Intrinsics.checkNotNullExpressionValue(pageView, "pageView");
            pdfPageViewHolder.applyFadeInAnimation(pageView);
            this.this$0.itemBinding.pageLoadingLayout.pdfViewPageLoadingProgress.setVisibility(8);
            Integer numBoxInt = Boxing.boxInt(this.this$0.itemBinding.pageView.getHeight());
            if (numBoxInt.intValue() <= 0) {
                numBoxInt = null;
            }
            this.this$1.renderer.schedulePrefetch(this.$pageNo, this.$width, numBoxInt != null ? numBoxInt.intValue() : this.this$1.context.getResources().getDisplayMetrics().heightPixels, this.this$1.parentView.getScrollDirection());
        } else {
            if (this.this$0.DEBUG_LOGS_ENABLED) {
                Log.w("PdfViewAdapter", "🚫 Skipping render for page " + this.$pageNo + " — ViewHolder now bound to " + this.this$0.currentBoundPage);
            }
            CommonUtils.Companion.BitmapPool.INSTANCE.recycleBitmap(this.$bitmap);
            this.this$0.retryRenderOnce(this.$page, this.$width, this.$height);
        }
        return Unit.INSTANCE;
    }
}
