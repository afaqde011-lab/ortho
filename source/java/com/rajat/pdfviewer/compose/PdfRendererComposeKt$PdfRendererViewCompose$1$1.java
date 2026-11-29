package com.rajat.pdfviewer.compose;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import com.rajat.pdfviewer.util.FileUtils;
import com.rajat.pdfviewer.util.PdfSource;
import java.io.File;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PdfRendererCompose.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.compose.PdfRendererComposeKt$PdfRendererViewCompose$1$1", f = "PdfRendererCompose.kt", i = {}, l = {41}, m = "invokeSuspend", n = {}, s = {})
final class PdfRendererComposeKt$PdfRendererViewCompose$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<File> $resolvedFile$delegate;
    final /* synthetic */ PdfSource $source;
    Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfRendererComposeKt$PdfRendererViewCompose$1$1(PdfSource pdfSource, Context context, MutableState<File> mutableState, Continuation<? super PdfRendererComposeKt$PdfRendererViewCompose$1$1> continuation) {
        super(2, continuation);
        this.$source = pdfSource;
        this.$context = context;
        this.$resolvedFile$delegate = mutableState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfRendererComposeKt$PdfRendererViewCompose$1$1(this.$source, this.$context, this.$resolvedFile$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfRendererComposeKt$PdfRendererViewCompose$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws IOException {
        MutableState<File> mutableState;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (this.$source instanceof PdfSource.PdfSourceFromAsset) {
                MutableState<File> mutableState2 = this.$resolvedFile$delegate;
                this.L$0 = mutableState2;
                this.label = 1;
                Object objFileFromAsset = FileUtils.INSTANCE.fileFromAsset(this.$context, ((PdfSource.PdfSourceFromAsset) this.$source).getAssetFileName(), this);
                if (objFileFromAsset == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutableState = mutableState2;
                obj = objFileFromAsset;
            }
            return Unit.INSTANCE;
        }
        if (i != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        mutableState = (MutableState) this.L$0;
        ResultKt.throwOnFailure(obj);
        mutableState.setValue((File) obj);
        return Unit.INSTANCE;
    }
}
