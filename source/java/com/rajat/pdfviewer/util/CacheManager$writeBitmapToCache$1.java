package com.rajat.pdfviewer.util;

import kotlin.Metadata;
import kotlin.Result;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.internal.IntCompanionObject;

/* JADX INFO: compiled from: CacheManager.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.util.CacheManager", f = "CacheManager.kt", i = {}, l = {70}, m = "writeBitmapToCache-0E7RQCE", n = {}, s = {})
final class CacheManager$writeBitmapToCache$1 extends ContinuationImpl {
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ CacheManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    CacheManager$writeBitmapToCache$1(CacheManager cacheManager, Continuation<? super CacheManager$writeBitmapToCache$1> continuation) {
        super(continuation);
        this.this$0 = cacheManager;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= IntCompanionObject.MIN_VALUE;
        Object objM74writeBitmapToCache0E7RQCE = this.this$0.m74writeBitmapToCache0E7RQCE(0, null, this);
        return objM74writeBitmapToCache0E7RQCE == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objM74writeBitmapToCache0E7RQCE : Result.m178boximpl(objM74writeBitmapToCache0E7RQCE);
    }
}
