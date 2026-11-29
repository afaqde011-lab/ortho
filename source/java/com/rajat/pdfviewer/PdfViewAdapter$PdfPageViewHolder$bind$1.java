package com.rajat.pdfviewer;

import android.graphics.Bitmap;
import android.util.Log;
import android.util.Size;
import android.widget.ImageView;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: PdfViewAdapter.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfViewAdapter$PdfPageViewHolder$bind$1", f = "PdfViewAdapter.kt", i = {}, l = {72}, m = "invokeSuspend", n = {}, s = {})
final class PdfViewAdapter$PdfPageViewHolder$bind$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ int $displayWidth;
    final /* synthetic */ int $position;
    int label;
    final /* synthetic */ PdfViewAdapter.PdfPageViewHolder this$0;
    final /* synthetic */ PdfViewAdapter this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfViewAdapter$PdfPageViewHolder$bind$1(PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder, int i, PdfViewAdapter pdfViewAdapter, int i2, Continuation<? super PdfViewAdapter$PdfPageViewHolder$bind$1> continuation) {
        super(2, continuation);
        this.this$0 = pdfPageViewHolder;
        this.$position = i;
        this.this$1 = pdfViewAdapter;
        this.$displayWidth = i2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0(PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder, int i, int i2, Size size) {
        if (pdfPageViewHolder.currentBoundPage != i) {
            return Unit.INSTANCE;
        }
        int width = (int) (i2 / (size.getWidth() / size.getHeight()));
        pdfPageViewHolder.updateLayoutParams(pdfPageViewHolder.itemBinding, width);
        pdfPageViewHolder.renderAndApplyBitmap(i, i2, width);
        return Unit.INSTANCE;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfViewAdapter$PdfPageViewHolder$bind$1(this.this$0, this.$position, this.this$1, this.$displayWidth, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfViewAdapter$PdfPageViewHolder$bind$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new PdfViewAdapter$PdfPageViewHolder$bind$1$cached$1(this.this$1, this.$position, null), this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        Bitmap bitmap = (Bitmap) obj;
        if (bitmap == null || this.this$0.currentBoundPage != this.$position) {
            PdfRendererCore pdfRendererCore = this.this$1.renderer;
            final int i2 = this.$position;
            final PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder = this.this$0;
            final int i3 = this.$displayWidth;
            pdfRendererCore.getPageDimensionsAsync(i2, new Function1() { // from class: com.rajat.pdfviewer.PdfViewAdapter$PdfPageViewHolder$bind$1$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj2) {
                    return PdfViewAdapter$PdfPageViewHolder$bind$1.invokeSuspend$lambda$0(pdfPageViewHolder, i2, i3, (Size) obj2);
                }
            });
            return Unit.INSTANCE;
        }
        if (this.this$0.DEBUG_LOGS_ENABLED) {
            Log.d("PdfViewAdapter", "✅ Loaded page " + this.$position + " from cache");
        }
        this.this$0.itemBinding.pageView.setImageBitmap(bitmap);
        this.this$0.hasRealBitmap = true;
        PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder2 = this.this$0;
        ImageView pageView = pdfPageViewHolder2.itemBinding.pageView;
        Intrinsics.checkNotNullExpressionValue(pageView, "pageView");
        pdfPageViewHolder2.applyFadeInAnimation(pageView);
        this.this$0.itemBinding.pageLoadingLayout.pdfViewPageLoadingProgress.setVisibility(8);
        return Unit.INSTANCE;
    }
}
