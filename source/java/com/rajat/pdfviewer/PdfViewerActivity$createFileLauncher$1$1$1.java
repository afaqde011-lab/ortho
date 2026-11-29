package com.rajat.pdfviewer;

import android.content.Context;
import android.net.Uri;
import android.widget.Toast;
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

/* JADX INFO: compiled from: PdfViewerActivity.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1", f = "PdfViewerActivity.kt", i = {}, l = {502, 507}, m = "invokeSuspend", n = {}, s = {})
final class PdfViewerActivity$createFileLauncher$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Uri $uri;
    int label;
    final /* synthetic */ PdfViewerActivity this$0;

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$2, reason: invalid class name */
    /* JADX INFO: compiled from: PdfViewerActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$2", f = "PdfViewerActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;
        final /* synthetic */ PdfViewerActivity this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(PdfViewerActivity pdfViewerActivity, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.this$0 = pdfViewerActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            PdfViewerActivity pdfViewerActivity = this.this$0;
            Context context = (Context) pdfViewerActivity;
            String str = pdfViewerActivity.file_saved_successfully;
            if (str == null) {
                Intrinsics.throwUninitializedPropertyAccessException("file_saved_successfully");
                str = null;
            }
            Toast.makeText(context, str, 0).show();
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$3, reason: invalid class name */
    /* JADX INFO: compiled from: PdfViewerActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$3", f = "PdfViewerActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;
        final /* synthetic */ PdfViewerActivity this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(PdfViewerActivity pdfViewerActivity, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.this$0 = pdfViewerActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Toast.makeText((Context) this.this$0, "Failed to save PDF", 0).show();
            return Unit.INSTANCE;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PdfViewerActivity$createFileLauncher$1$1$1(PdfViewerActivity pdfViewerActivity, Uri uri, Continuation<? super PdfViewerActivity$createFileLauncher$1$1$1> continuation) {
        super(2, continuation);
        this.this$0 = pdfViewerActivity;
        this.$uri = uri;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PdfViewerActivity$createFileLauncher$1$1$1(this.this$0, this.$uri, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((PdfViewerActivity$createFileLauncher$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:37:0x008a, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1.AnonymousClass2(r9.this$0, null), r9) == r0) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00be, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1.AnonymousClass3(r9.this$0, null), r9) == r0) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00c0, code lost:
    
        return r0;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r10) {
        /*
            r9 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r9.label
            r2 = 1
            r3 = 2
            r4 = 0
            if (r1 == 0) goto L23
            if (r1 == r2) goto L1c
            if (r1 != r3) goto L14
            kotlin.ResultKt.throwOnFailure(r10)
            goto Lc1
        L14:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r0)
            throw r10
        L1c:
            kotlin.ResultKt.throwOnFailure(r10)     // Catch: java.lang.Exception -> L21
            goto Lc1
        L21:
            r10 = move-exception
            goto L8d
        L23:
            kotlin.ResultKt.throwOnFailure(r10)
            java.io.File r10 = new java.io.File     // Catch: java.lang.Exception -> L21
            com.rajat.pdfviewer.PdfViewerActivity r1 = r9.this$0     // Catch: java.lang.Exception -> L21
            java.lang.String r1 = r1.getDownloadedFilePath()     // Catch: java.lang.Exception -> L21
            if (r1 != 0) goto L33
            kotlin.Unit r10 = kotlin.Unit.INSTANCE     // Catch: java.lang.Exception -> L21
            return r10
        L33:
            r10.<init>(r1)     // Catch: java.lang.Exception -> L21
            com.rajat.pdfviewer.PdfViewerActivity r1 = r9.this$0     // Catch: java.lang.Exception -> L21
            android.content.ContentResolver r1 = r1.getContentResolver()     // Catch: java.lang.Exception -> L21
            android.net.Uri r5 = r9.$uri     // Catch: java.lang.Exception -> L21
            java.io.OutputStream r1 = r1.openOutputStream(r5)     // Catch: java.lang.Exception -> L21
            if (r1 == 0) goto L72
            java.io.Closeable r1 = (java.io.Closeable) r1     // Catch: java.lang.Exception -> L21
            r5 = r1
            java.io.OutputStream r5 = (java.io.OutputStream) r5     // Catch: java.lang.Throwable -> L6b
            java.io.FileInputStream r6 = new java.io.FileInputStream     // Catch: java.lang.Throwable -> L6b
            r6.<init>(r10)     // Catch: java.lang.Throwable -> L6b
            java.io.Closeable r6 = (java.io.Closeable) r6     // Catch: java.lang.Throwable -> L6b
            r10 = r6
            java.io.FileInputStream r10 = (java.io.FileInputStream) r10     // Catch: java.lang.Throwable -> L64
            java.io.InputStream r10 = (java.io.InputStream) r10     // Catch: java.lang.Throwable -> L64
            r7 = 0
            long r7 = kotlin.io.ByteStreamsKt.copyTo$default(r10, r5, r7, r3, r4)     // Catch: java.lang.Throwable -> L64
            kotlin.io.CloseableKt.closeFinally(r6, r4)     // Catch: java.lang.Throwable -> L6b
            kotlin.coroutines.jvm.internal.Boxing.boxLong(r7)     // Catch: java.lang.Throwable -> L6b
            kotlin.io.CloseableKt.closeFinally(r1, r4)     // Catch: java.lang.Exception -> L21
            goto L72
        L64:
            r10 = move-exception
            throw r10     // Catch: java.lang.Throwable -> L66
        L66:
            r2 = move-exception
            kotlin.io.CloseableKt.closeFinally(r6, r10)     // Catch: java.lang.Throwable -> L6b
            throw r2     // Catch: java.lang.Throwable -> L6b
        L6b:
            r10 = move-exception
            throw r10     // Catch: java.lang.Throwable -> L6d
        L6d:
            r2 = move-exception
            kotlin.io.CloseableKt.closeFinally(r1, r10)     // Catch: java.lang.Exception -> L21
            throw r2     // Catch: java.lang.Exception -> L21
        L72:
            kotlinx.coroutines.MainCoroutineDispatcher r10 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L21
            kotlin.coroutines.CoroutineContext r10 = (kotlin.coroutines.CoroutineContext) r10     // Catch: java.lang.Exception -> L21
            com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$2 r1 = new com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$2     // Catch: java.lang.Exception -> L21
            com.rajat.pdfviewer.PdfViewerActivity r5 = r9.this$0     // Catch: java.lang.Exception -> L21
            r1.<init>(r5, r4)     // Catch: java.lang.Exception -> L21
            kotlin.jvm.functions.Function2 r1 = (kotlin.jvm.functions.Function2) r1     // Catch: java.lang.Exception -> L21
            r5 = r9
            kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5     // Catch: java.lang.Exception -> L21
            r9.label = r2     // Catch: java.lang.Exception -> L21
            java.lang.Object r10 = kotlinx.coroutines.BuildersKt.withContext(r10, r1, r5)     // Catch: java.lang.Exception -> L21
            if (r10 != r0) goto Lc1
            goto Lc0
        L8d:
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            java.lang.String r2 = "Error saving PDF: "
            r1.<init>(r2)
            java.lang.String r2 = r10.getMessage()
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            java.lang.Throwable r10 = (java.lang.Throwable) r10
            java.lang.String r2 = "PdfViewerActivity"
            android.util.Log.e(r2, r1, r10)
            kotlinx.coroutines.MainCoroutineDispatcher r10 = kotlinx.coroutines.Dispatchers.getMain()
            kotlin.coroutines.CoroutineContext r10 = (kotlin.coroutines.CoroutineContext) r10
            com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$3 r1 = new com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1$3
            com.rajat.pdfviewer.PdfViewerActivity r2 = r9.this$0
            r1.<init>(r2, r4)
            kotlin.jvm.functions.Function2 r1 = (kotlin.jvm.functions.Function2) r1
            r2 = r9
            kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
            r9.label = r3
            java.lang.Object r10 = kotlinx.coroutines.BuildersKt.withContext(r10, r1, r2)
            if (r10 != r0) goto Lc1
        Lc0:
            return r0
        Lc1:
            kotlin.Unit r10 = kotlin.Unit.INSTANCE
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfViewerActivity$createFileLauncher$1$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
