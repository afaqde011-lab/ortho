package com.rajat.pdfviewer;

import android.graphics.Bitmap;
import android.os.Handler;
import android.util.Log;
import android.widget.ImageView;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: PdfViewAdapter.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1", f = "PdfViewAdapter.kt", i = {}, l = {159}, m = "invokeSuspend", n = {}, s = {})
final class PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Ref.IntRef $attempt;
    final /* synthetic */ long $delayMs;
    final /* synthetic */ int $page;
    final /* synthetic */ int $retries;
    final /* synthetic */ Ref.ObjectRef<Runnable> $task;
    int label;
    final /* synthetic */ PdfViewAdapter.PdfPageViewHolder this$0;
    final /* synthetic */ PdfViewAdapter this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1(PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder, int i, Ref.IntRef intRef, int i2, Ref.ObjectRef<Runnable> objectRef, long j, PdfViewAdapter pdfViewAdapter, Continuation<? super PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1> continuation) {
        super(2, continuation);
        this.this$0 = pdfPageViewHolder;
        this.$page = i;
        this.$attempt = intRef;
        this.$retries = i2;
        this.$task = objectRef;
        this.$delayMs = j;
        this.this$1 = pdfViewAdapter;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1(this.this$0, this.$page, this.$attempt, this.$retries, this.$task, this.$delayMs, this.this$1, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        Runnable runnable = null;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new PdfViewAdapter$PdfPageViewHolder$startPersistentFallbackRender$1$run$1$cached$1(this.this$1, this.$page, null), this);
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
        if (bitmap == null || this.this$0.currentBoundPage != this.$page) {
            this.$attempt.element++;
            if (this.$attempt.element < this.$retries) {
                Handler handler = this.this$0.fallbackHandler;
                if (this.$task.element == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                } else {
                    runnable = this.$task.element;
                }
                handler.postDelayed(runnable, this.$delayMs);
            }
        } else {
            if (this.this$0.DEBUG_LOGS_ENABLED) {
                Log.d("PdfViewAdapter", "🕒 Fallback applied for page " + this.$page + " on attempt " + this.$attempt.element);
            }
            this.this$0.itemBinding.pageView.setImageBitmap(bitmap);
            this.this$0.hasRealBitmap = true;
            PdfViewAdapter.PdfPageViewHolder pdfPageViewHolder = this.this$0;
            ImageView pageView = pdfPageViewHolder.itemBinding.pageView;
            Intrinsics.checkNotNullExpressionValue(pageView, "pageView");
            pdfPageViewHolder.applyFadeInAnimation(pageView);
            this.this$0.itemBinding.pageLoadingLayout.pdfViewPageLoadingProgress.setVisibility(8);
        }
        return Unit.INSTANCE;
    }
}
