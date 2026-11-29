package com.rajat.pdfviewer.util;

import android.graphics.Bitmap;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: CacheManager.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.util.CacheManager$writeBitmapToCache$2", f = "CacheManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class CacheManager$writeBitmapToCache$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends Boolean>>, Object> {
    final /* synthetic */ Bitmap $bitmap;
    final /* synthetic */ int $pageNo;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ CacheManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    CacheManager$writeBitmapToCache$2(CacheManager cacheManager, int i, Bitmap bitmap, Continuation<? super CacheManager$writeBitmapToCache$2> continuation) {
        super(2, continuation);
        this.this$0 = cacheManager;
        this.$pageNo = i;
        this.$bitmap = bitmap;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        CacheManager$writeBitmapToCache$2 cacheManager$writeBitmapToCache$2 = new CacheManager$writeBitmapToCache$2(this.this$0, this.$pageNo, this.$bitmap, continuation);
        cacheManager$writeBitmapToCache$2.L$0 = obj;
        return cacheManager$writeBitmapToCache$2;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends Boolean>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Result<Boolean>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Result<Boolean>> continuation) {
        return ((CacheManager$writeBitmapToCache$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM7735constructorimpl;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        CacheManager cacheManager = this.this$0;
        int i = this.$pageNo;
        Bitmap bitmap = this.$bitmap;
        try {
            Result.Companion companion = Result.INSTANCE;
            cacheManager.cacheDir.mkdirs();
            File file = new File(cacheManager.cacheDir, FileUtils.cachedFileNameWithFormat$default(FileUtils.INSTANCE, Boxing.boxInt(i), null, 2, null));
            File parentFile = file.getParentFile();
            if (parentFile != null) {
                Boxing.boxBoolean(parentFile.mkdirs());
            }
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                boolean zCompress = bitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                CloseableKt.closeFinally(fileOutputStream, null);
                objM7735constructorimpl = Result.m7735constructorimpl(Boxing.boxBoolean(zCompress));
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(fileOutputStream, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM7735constructorimpl = Result.m7735constructorimpl(ResultKt.createFailure(th3));
        }
        int i2 = this.$pageNo;
        Throwable thM7738exceptionOrNullimpl = Result.m7738exceptionOrNullimpl(objM7735constructorimpl);
        if (thM7738exceptionOrNullimpl != null) {
            Log.e("CacheManager", "Error writing bitmap to cache (Page " + i2 + ')', thM7738exceptionOrNullimpl);
        }
        return Result.m7734boximpl(objM7735constructorimpl);
    }
}
