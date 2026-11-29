package com.rajat.pdfviewer;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.rajat.pdfviewer.util.CacheStrategy;
import java.io.File;
import java.io.IOException;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.OkHttpClient;
import okhttp3.Protocol;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: PdfDownloader.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0007\u0018\u0000 #2\u00020\u0001:\u0002\"#B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\b\b\u0002\u0010\f\u001a\u00020\r¢\u0006\u0004\b\u000e\u0010\u000fJ\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0007H\u0082@¢\u0006\u0002\u0010\u0014J\u001e\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u0017H\u0082@¢\u0006\u0002\u0010\u0018J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cH\u0002J\u001e\u0010\u001d\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u0017H\u0082@¢\u0006\u0002\u0010\u0018J\u0010\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0013\u001a\u00020\u0007H\u0002J\u0010\u0010 \u001a\u00020\u00112\u0006\u0010!\u001a\u00020\u001fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006$"}, d2 = {"Lcom/rajat/pdfviewer/PdfDownloader;", "", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "headers", "Lcom/rajat/pdfviewer/HeaderData;", "url", "", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "Lcom/rajat/pdfviewer/PdfDownloader$StatusListener;", "httpClient", "Lokhttp3/OkHttpClient;", "<init>", "(Lkotlinx/coroutines/CoroutineScope;Lcom/rajat/pdfviewer/HeaderData;Ljava/lang/String;Lcom/rajat/pdfviewer/util/CacheStrategy;Lcom/rajat/pdfviewer/PdfDownloader$StatusListener;Lokhttp3/OkHttpClient;)V", "start", "", "checkAndDownload", "downloadUrl", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "retryDownload", "pdfFile", "Ljava/io/File;", "(Ljava/lang/String;Ljava/io/File;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "isInvalidFileError", "", "error", "Ljava/io/IOException;", "downloadFile", "makeNetworkRequest", "Lokhttp3/Response;", "validateResponse", "response", "StatusListener", "Companion", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PdfDownloader {
    private static final int MAX_RETRIES = 2;
    private static final long RETRY_DELAY = 2000;
    private static final String TAG = "PdfDownloader";
    private final CacheStrategy cacheStrategy;
    private final CoroutineScope coroutineScope;
    private final HeaderData headers;
    private final OkHttpClient httpClient;
    private final StatusListener listener;
    private final String url;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0003\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&J\b\u0010\u0004\u001a\u00020\u0005H&J\u0018\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\bH&J\u0010\u0010\n\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\fH&J\u0010\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u000fH&¨\u0006\u0010"}, d2 = {"Lcom/rajat/pdfviewer/PdfDownloader$StatusListener;", "", "getContext", "Landroid/content/Context;", "onDownloadStart", "", "onDownloadProgress", "currentBytes", "", "totalBytes", "onDownloadSuccess", "downloadedFile", "Ljava/io/File;", "onDownloadError", "error", "", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public interface StatusListener {
        Context getContext();

        void onDownloadError(Throwable error);

        void onDownloadProgress(long currentBytes, long totalBytes);

        void onDownloadStart();

        void onDownloadSuccess(File downloadedFile);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$checkAndDownload$1, reason: invalid class name */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader", f = "PdfDownloader.kt", i = {0, 0, 1, 1}, l = {72, 82, 83, 87}, m = "checkAndDownload", n = {"downloadUrl", "cachedFileName", "downloadUrl", "pdfFile"}, s = {"L$0", "L$1", "L$0", "L$1"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PdfDownloader.this.checkAndDownload(null, this);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$retryDownload$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader", f = "PdfDownloader.kt", i = {0, 0, 1, 1, 1, 3, 3, 3, 4, 4, 4}, l = {93, 99, 103, 113, 115}, m = "retryDownload", n = {"downloadUrl", "pdfFile", "downloadUrl", "pdfFile", "attempt", "downloadUrl", "pdfFile", "attempt", "downloadUrl", "pdfFile", "attempt"}, s = {"L$0", "L$1", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0", "L$0", "L$1", "I$0"})
    static final class C07341 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C07341(Continuation<? super C07341> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PdfDownloader.this.retryDownload(null, null, this);
        }
    }

    public PdfDownloader(CoroutineScope coroutineScope, HeaderData headers, String url, CacheStrategy cacheStrategy, StatusListener listener, OkHttpClient httpClient) {
        Intrinsics.checkNotNullParameter(coroutineScope, "coroutineScope");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(cacheStrategy, "cacheStrategy");
        Intrinsics.checkNotNullParameter(listener, "listener");
        Intrinsics.checkNotNullParameter(httpClient, "httpClient");
        this.coroutineScope = coroutineScope;
        this.headers = headers;
        this.url = url;
        this.cacheStrategy = cacheStrategy;
        this.listener = listener;
        this.httpClient = httpClient;
    }

    public /* synthetic */ PdfDownloader(CoroutineScope coroutineScope, HeaderData headerData, String str, CacheStrategy cacheStrategy, StatusListener statusListener, OkHttpClient okHttpClient, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(coroutineScope, headerData, str, cacheStrategy, statusListener, (i & 32) != 0 ? INSTANCE.defaultHttpClient() : okHttpClient);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$start$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$start$1", f = "PdfDownloader.kt", i = {}, l = {45, 52}, m = "invokeSuspend", n = {}, s = {})
    static final class C07361 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C07361(Continuation<? super C07361> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfDownloader.this.new C07361(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07361) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:15:0x0056, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfDownloader.C07361.C01811(r5.this$0, null), r5) == r0) goto L21;
         */
        /* JADX WARN: Code restructure failed: missing block: B:20:0x006b, code lost:
        
            if (r6.checkAndDownload(r6.url, r5) == r0) goto L21;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r6) {
            /*
                r5 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r5.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r6)
                goto L6e
            L12:
                java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r6.<init>(r0)
                throw r6
            L1a:
                kotlin.ResultKt.throwOnFailure(r6)
                goto L59
            L1e:
                kotlin.ResultKt.throwOnFailure(r6)
                com.rajat.pdfviewer.PdfDownloader r6 = com.rajat.pdfviewer.PdfDownloader.this
                java.lang.String r6 = com.rajat.pdfviewer.PdfDownloader.access$getUrl$p(r6)
                java.lang.String r1 = "http://"
                boolean r6 = kotlin.text.StringsKt.startsWith(r6, r1, r3)
                if (r6 != 0) goto L5c
                com.rajat.pdfviewer.PdfDownloader r6 = com.rajat.pdfviewer.PdfDownloader.this
                java.lang.String r6 = com.rajat.pdfviewer.PdfDownloader.access$getUrl$p(r6)
                java.lang.String r1 = "https://"
                boolean r6 = kotlin.text.StringsKt.startsWith(r6, r1, r3)
                if (r6 != 0) goto L5c
                kotlinx.coroutines.MainCoroutineDispatcher r6 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r6 = (kotlin.coroutines.CoroutineContext) r6
                com.rajat.pdfviewer.PdfDownloader$start$1$1 r1 = new com.rajat.pdfviewer.PdfDownloader$start$1$1
                com.rajat.pdfviewer.PdfDownloader r2 = com.rajat.pdfviewer.PdfDownloader.this
                r4 = 0
                r1.<init>(r2, r4)
                kotlin.jvm.functions.Function2 r1 = (kotlin.jvm.functions.Function2) r1
                r2 = r5
                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                r5.label = r3
                java.lang.Object r6 = kotlinx.coroutines.BuildersKt.withContext(r6, r1, r2)
                if (r6 != r0) goto L59
                goto L6d
            L59:
                kotlin.Unit r6 = kotlin.Unit.INSTANCE
                return r6
            L5c:
                com.rajat.pdfviewer.PdfDownloader r6 = com.rajat.pdfviewer.PdfDownloader.this
                java.lang.String r1 = com.rajat.pdfviewer.PdfDownloader.access$getUrl$p(r6)
                r3 = r5
                kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
                r5.label = r2
                java.lang.Object r6 = com.rajat.pdfviewer.PdfDownloader.access$checkAndDownload(r6, r1, r3)
                if (r6 != r0) goto L6e
            L6d:
                return r0
            L6e:
                kotlin.Unit r6 = kotlin.Unit.INSTANCE
                return r6
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfDownloader.C07361.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$start$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PdfDownloader.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$start$1$1", f = "PdfDownloader.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C01811 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ PdfDownloader this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01811(PdfDownloader pdfDownloader, Continuation<? super C01811> continuation) {
                super(2, continuation);
                this.this$0 = pdfDownloader;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01811(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01811) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.listener.onDownloadError(new IllegalArgumentException("Invalid URL scheme: " + this.this$0.url + ". Expected HTTP or HTTPS."));
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final void start() {
        BuildersKt__Builders_commonKt.launch$default(this.coroutineScope, Dispatchers.getIO(), null, new C07361(null), 2, null);
    }

    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/rajat/pdfviewer/PdfDownloader$Companion;", "", "<init>", "()V", "TAG", "", "MAX_RETRIES", "", "RETRY_DELAY", "", "defaultHttpClient", "Lokhttp3/OkHttpClient;", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final OkHttpClient defaultHttpClient() {
            return new OkHttpClient.Builder().followRedirects(true).followSslRedirects(true).protocols(CollectionsKt.listOf((Object[]) new Protocol[]{Protocol.HTTP_2, Protocol.HTTP_1_1})).build();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:37:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:42:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:43:0x00ed A[PHI: r6 r11
  0x00ed: PHI (r6v5 java.io.File) = (r6v4 java.io.File), (r6v4 java.io.File), (r6v6 java.io.File) binds: [B:28:0x00ad, B:30:0x00b3, B:42:0x00eb] A[DONT_GENERATE, DONT_INLINE]
  0x00ed: PHI (r11v6 java.lang.String) = (r11v2 java.lang.String), (r11v2 java.lang.String), (r11v9 java.lang.String) binds: [B:28:0x00ad, B:30:0x00b3, B:42:0x00eb] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x00e5, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(r12, r2, r0) == r1) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x00f7, code lost:
    
        if (retryDownload(r11, r6, r0) == r1) goto L45;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object checkAndDownload(java.lang.String r11, kotlin.coroutines.Continuation<? super kotlin.Unit> r12) {
        /*
            Method dump skipped, instruction units count: 253
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfDownloader.checkAndDownload(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$checkAndDownload$2, reason: invalid class name */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$checkAndDownload$2", f = "PdfDownloader.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ File $pdfFile;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(File file, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$pdfFile = file;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfDownloader.this.new AnonymousClass2(this.$pdfFile, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                PdfDownloader.this.listener.onDownloadSuccess(this.$pdfFile);
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x00a2 A[Catch: IOException -> 0x005f, TRY_ENTER, TryCatch #0 {IOException -> 0x005f, blocks: (B:31:0x00a2, B:34:0x00b1, B:21:0x005b), top: B:53:0x0029 }] */
    /* JADX WARN: Code duplicated, block: B:33:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:51:0x0123  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0099, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(r15, r2, r0) == r1) goto L50;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00d1, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(r13, r14, r0) == r1) goto L50;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r12v0, types: [com.rajat.pdfviewer.PdfDownloader] */
    /* JADX WARN: Type inference failed for: r13v0, types: [int, java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r13v10 */
    /* JADX WARN: Type inference failed for: r13v18 */
    /* JADX WARN: Type inference failed for: r13v19 */
    /* JADX WARN: Type inference failed for: r2v0, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:46:0x0104 -> B:30:0x00a0). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:49:0x0120 -> B:30:0x00a0). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object retryDownload(java.lang.String r13, java.io.File r14, kotlin.coroutines.Continuation<? super kotlin.Unit> r15) {
        /*
            Method dump skipped, instruction units count: 294
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfDownloader.retryDownload(java.lang.String, java.io.File, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$retryDownload$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$retryDownload$2", f = "PdfDownloader.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C07352 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C07352(Continuation<? super C07352> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfDownloader.this.new C07352(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07352) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                PdfDownloader.this.listener.onDownloadStart();
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$retryDownload$3, reason: invalid class name */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$retryDownload$3", f = "PdfDownloader.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ IOException $e;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(IOException iOException, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$e = iOException;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfDownloader.this.new AnonymousClass3(this.$e, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                StatusListener statusListener = PdfDownloader.this.listener;
                String message = this.$e.getMessage();
                if (message == null) {
                    message = "Invalid PDF";
                }
                statusListener.onDownloadError(new InvalidPdfException(message));
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$retryDownload$4, reason: invalid class name */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$retryDownload$4", f = "PdfDownloader.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ IOException $e;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(IOException iOException, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$e = iOException;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfDownloader.this.new AnonymousClass4(this.$e, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            PdfDownloader.this.listener.onDownloadError(new DownloadFailedException("Failed after 2 attempts", this.$e));
            return Unit.INSTANCE;
        }
    }

    private final boolean isInvalidFileError(IOException error) {
        String message = error.getMessage();
        if (message == null) {
            return false;
        }
        String str = message;
        return StringsKt.contains((CharSequence) str, (CharSequence) "Invalid content type", true) || StringsKt.contains((CharSequence) str, (CharSequence) "Downloaded file is not a valid PDF", true);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$downloadFile$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$downloadFile$2", f = "PdfDownloader.kt", i = {0, 1, 2}, l = {139, 162, 169}, m = "invokeSuspend", n = {"tempFile", "tempFile", "tempFile"}, s = {"L$0", "L$0", "L$0"})
    static final class C07332 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $downloadUrl;
        final /* synthetic */ File $pdfFile;
        Object L$0;
        int label;
        final /* synthetic */ PdfDownloader this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07332(File file, PdfDownloader pdfDownloader, String str, Continuation<? super C07332> continuation) {
            super(2, continuation);
            this.$pdfFile = file;
            this.this$0 = pdfDownloader;
            this.$downloadUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07332(this.$pdfFile, this.this$0, this.$downloadUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07332) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:32:0x008e A[Catch: Exception -> 0x0125, TRY_LEAVE, TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code duplicated, block: B:38:0x00c5 A[Catch: Exception -> 0x0125, TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code duplicated, block: B:40:0x00d6  */
        /* JADX WARN: Code duplicated, block: B:41:0x00d7 A[Catch: Exception -> 0x0125, PHI: r3 r10
  0x00d7: PHI (r3v14 java.lang.Object) = (r3v12 java.lang.Object), (r3v24 java.lang.Object) binds: [B:39:0x00d4, B:16:0x0032] A[DONT_GENERATE, DONT_INLINE]
  0x00d7: PHI (r10v3 java.io.File) = (r10v2 java.io.File), (r10v4 java.io.File) binds: [B:39:0x00d4, B:16:0x0032] A[DONT_GENERATE, DONT_INLINE], TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code duplicated, block: B:43:0x00df A[Catch: Exception -> 0x0125, TRY_LEAVE, TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code duplicated, block: B:48:0x0118 A[Catch: Exception -> 0x0125, TRY_ENTER, TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x0128 A[Catch: Exception -> 0x0125, TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code duplicated, block: B:66:0x0143 A[Catch: Exception -> 0x0125, TryCatch #5 {Exception -> 0x0125, blocks: (B:41:0x00d7, B:43:0x00df, B:48:0x0118, B:49:0x0124, B:30:0x007b, B:32:0x008e, B:36:0x00ba, B:38:0x00c5, B:52:0x0128, B:53:0x0132, B:64:0x013f, B:65:0x0142, B:66:0x0143, B:67:0x014a, B:33:0x0092, B:35:0x00b5, B:58:0x0137, B:59:0x013a, B:34:0x009c, B:56:0x0135, B:62:0x013d), top: B:80:0x007b, inners: #4, #6 }] */
        /* JADX WARN: Code restructure failed: missing block: B:44:0x0112, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfDownloader.C07332.C01802(r16.this$0, r16.$pdfFile, null), r16) == r2) goto L45;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:43:0x00df, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r3v0, types: [int] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r17) throws java.lang.Exception {
            /*
                Method dump skipped, instruction units count: 337
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfDownloader.C07332.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$3$lambda$2$lambda$1(final PdfDownloader pdfDownloader, final ResponseBody responseBody, final long j) {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.rajat.pdfviewer.PdfDownloader$downloadFile$2$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PdfDownloader.C07332.invokeSuspend$lambda$3$lambda$2$lambda$1$lambda$0(pdfDownloader, j, responseBody);
                }
            });
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$3$lambda$2$lambda$1$lambda$0(PdfDownloader pdfDownloader, long j, ResponseBody responseBody) {
            pdfDownloader.listener.onDownloadProgress(j, responseBody.getContentLength());
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfDownloader$downloadFile$2$2, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PdfDownloader.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfDownloader$downloadFile$2$2", f = "PdfDownloader.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C01802 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ File $pdfFile;
            int label;
            final /* synthetic */ PdfDownloader this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01802(PdfDownloader pdfDownloader, File file, Continuation<? super C01802> continuation) {
                super(2, continuation);
                this.this$0 = pdfDownloader;
                this.$pdfFile = file;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01802(this.this$0, this.$pdfFile, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01802) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.listener.onDownloadSuccess(this.$pdfFile);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object downloadFile(String str, File file, Continuation<? super Unit> continuation) {
        Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C07332(file, this, str, null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Response makeNetworkRequest(String downloadUrl) {
        Request.Builder builderUrl = new Request.Builder().url(downloadUrl);
        for (Map.Entry<String, String> entry : this.headers.getHeaders().entrySet()) {
            builderUrl.addHeader(entry.getKey(), entry.getValue());
        }
        return this.httpClient.newCall(builderUrl.build()).execute();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void validateResponse(Response response) throws InvalidPdfException, DownloadFailedException {
        if (!response.isSuccessful()) {
            throw new DownloadFailedException("Failed to download PDF, HTTP Status: " + response.code(), null, 2, null);
        }
        String strHeader = response.header("Content-Type", "");
        String str = strHeader;
        if (str == null || str.length() == 0 || StringsKt.contains((CharSequence) str, (CharSequence) "application/pdf", true)) {
            return;
        }
        throw new InvalidPdfException("Invalid content type received: " + strHeader + ". Expected a PDF file.");
    }
}
