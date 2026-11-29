package com.rajat.pdfviewer;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.pdf.PdfRenderer;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import android.util.Size;
import com.facebook.places.model.PlaceFields;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;
import com.ibm.icu.lang.UCharacter;
import com.rajat.pdfviewer.util.CacheManager;
import com.rajat.pdfviewer.util.CacheStrategy;
import com.rajat.pdfviewer.util.CommonUtils;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Paths;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jdk7.AutoCloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import net.zetetic.database.sqlcipher.SQLiteDatabase;

/* JADX INFO: compiled from: PdfRendererCore.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\u008c\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\b\u0007\u0018\u0000 M2\u00020\u0001:\u0001MB!\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\u0006\u0010\"\u001a\u00020\u0013J\u0018\u0010#\u001a\u0004\u0018\u00010$2\u0006\u0010%\u001a\u00020\u0013H\u0086@¢\u0006\u0002\u0010&J\u001e\u0010'\u001a\u00020(2\u0006\u0010%\u001a\u00020\u00132\u0006\u0010)\u001a\u00020$H\u0082@¢\u0006\u0002\u0010*J\u0016\u0010+\u001a\u00020\u000b2\u0006\u0010%\u001a\u00020\u0013H\u0082@¢\u0006\u0002\u0010&Ji\u0010,\u001a\u00020(2\u0006\u0010%\u001a\u00020\u00132\u0006\u0010)\u001a\u00020$2Q\b\u0002\u0010-\u001aK\u0012\u0013\u0012\u00110\u000b¢\u0006\f\b/\u0012\b\b0\u0012\u0004\b\b(1\u0012\u0013\u0012\u00110\u0013¢\u0006\f\b/\u0012\b\b0\u0012\u0004\b\b(%\u0012\u0015\u0012\u0013\u0018\u00010$¢\u0006\f\b/\u0012\b\b0\u0012\u0004\b\b()\u0012\u0004\u0012\u00020(\u0018\u00010.J(\u00102\u001a\u0004\u0018\u00010$2\u0006\u0010%\u001a\u00020\u00132\u0006\u00103\u001a\u00020\u00132\u0006\u00104\u001a\u00020\u0013H\u0086@¢\u0006\u0002\u00105J\u0006\u00106\u001a\u00020(J&\u00107\u001a\u00020(2\u0006\u00108\u001a\u00020\u00132\u0006\u00103\u001a\u00020\u00132\u0006\u00104\u001a\u00020\u00132\u0006\u00109\u001a\u00020\u0013J.\u0010:\u001a\u00020(2\u0006\u00108\u001a\u00020\u00132\u0006\u0010;\u001a\u00020\u00132\u0006\u0010<\u001a\u00020\u00132\u0006\u00109\u001a\u00020\u0013H\u0082@¢\u0006\u0002\u0010=J\"\u0010>\u001a\u00020(2\u0006\u0010%\u001a\u00020\u00132\u0012\u0010?\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020(0@J\u0006\u0010A\u001a\u00020\u0015J\u0014\u0010B\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0015\u0018\u00010CJ6\u0010D\u001a\u0004\u0018\u0001HE\"\u0004\b\u0000\u0010E2\u0006\u0010%\u001a\u00020\u00132\u0016\u0010F\u001a\u0012\u0012\b\u0012\u00060\u001bR\u00020\u0007\u0012\u0004\u0012\u0002HE0@H\u0082@¢\u0006\u0002\u0010GJ\u0016\u0010H\u001a\b\u0018\u00010\u001bR\u00020\u00072\u0006\u0010%\u001a\u00020\u0013H\u0002J\u000e\u0010I\u001a\u00020(2\u0006\u0010%\u001a\u00020\u0013J\u0006\u0010J\u001a\u00020(J\b\u0010K\u001a\u00020(H\u0002J\u0006\u0010L\u001a\u00020(R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0018R\u001e\u0010\u0019\u001a\u0012\u0012\u0004\u0012\u00020\u0013\u0012\b\u0012\u00060\u001bR\u00020\u00070\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u001d0\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020 0\u001fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\u001dX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006N"}, d2 = {"Lcom/rajat/pdfviewer/PdfRendererCore;", "", "fileDescriptor", "Landroid/os/ParcelFileDescriptor;", "cacheManager", "Lcom/rajat/pdfviewer/util/CacheManager;", "pdfRenderer", "Landroid/graphics/pdf/PdfRenderer;", "<init>", "(Landroid/os/ParcelFileDescriptor;Lcom/rajat/pdfviewer/util/CacheManager;Landroid/graphics/pdf/PdfRenderer;)V", "isRendererOpen", "", "scope", "Lkotlinx/coroutines/CoroutineScope;", "renderLock", "Lkotlinx/coroutines/sync/Mutex;", "pageCount", "Ljava/util/concurrent/atomic/AtomicInteger;", "totalPagesRendered", "", "totalRenderTime", "", "slowestRenderTime", "slowestPage", "Ljava/lang/Integer;", "openPages", "Ljava/util/concurrent/ConcurrentHashMap;", "Landroid/graphics/pdf/PdfRenderer$Page;", "renderJobs", "Lkotlinx/coroutines/Job;", "pageDimensionCache", "", "Landroid/util/Size;", "prefetchJob", "getPageCount", "getBitmapFromCache", "Landroid/graphics/Bitmap;", "pageNo", "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "addBitmapToMemoryCache", "", "bitmap", "(ILandroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "pageExistInCache", "renderPage", "onBitmapReady", "Lkotlin/Function3;", "Lkotlin/ParameterName;", "name", "success", "renderPageAsync", "width", "height", "(IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "preloadPageDimensions", "schedulePrefetch", "currentPage", HiAnalyticsConstant.HaKey.BI_KEY_DIRECTION, "prefetchPagesAround", "fallbackWidth", "fallbackHeight", "(IIIILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getPageDimensionsAsync", "callback", "Lkotlin/Function1;", "averageRenderTime", "slowestPageInfo", "Lkotlin/Pair;", "withPdfPage", "T", "block", "(ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "openPageSafely", "cancelRender", "cancelPrefetch", "closeAllOpenPages", "closePdfRender", "Companion", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PdfRendererCore {
    private static final String LOG_TAG = "PdfRendererCore";
    private static final String METRICS_TAG = "PdfRendererCore_Metrics";
    public static final int prefetchDistance = 2;
    private final CacheManager cacheManager;
    private final ParcelFileDescriptor fileDescriptor;
    private boolean isRendererOpen;
    private final ConcurrentHashMap<Integer, PdfRenderer.Page> openPages;
    private final AtomicInteger pageCount;
    private final Map<Integer, Size> pageDimensionCache;
    private final PdfRenderer pdfRenderer;
    private Job prefetchJob;
    private final ConcurrentHashMap<Integer, Job> renderJobs;
    private final Mutex renderLock;
    private final CoroutineScope scope;
    private Integer slowestPage;
    private long slowestRenderTime;
    private int totalPagesRendered;
    private long totalRenderTime;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static boolean enableDebugMetrics = true;

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$prefetchPagesAround$1, reason: invalid class name */
    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore", f = "PdfRendererCore.kt", i = {0, 0, 0, 0, 0}, l = {186}, m = "prefetchPagesAround", n = {"destination$iv$iv", "element$iv$iv", "currentPage", "fallbackWidth", "fallbackHeight"}, s = {"L$0", "L$2", "I$0", "I$1", "I$2"})
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        int I$2;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PdfRendererCore.this.prefetchPagesAround(0, 0, 0, 0, this);
        }
    }

    public /* synthetic */ PdfRendererCore(ParcelFileDescriptor parcelFileDescriptor, CacheManager cacheManager, PdfRenderer pdfRenderer, DefaultConstructorMarker defaultConstructorMarker) {
        this(parcelFileDescriptor, cacheManager, pdfRenderer);
    }

    private PdfRendererCore(ParcelFileDescriptor parcelFileDescriptor, CacheManager cacheManager, PdfRenderer pdfRenderer) {
        this.fileDescriptor = parcelFileDescriptor;
        this.cacheManager = cacheManager;
        this.pdfRenderer = pdfRenderer;
        this.isRendererOpen = true;
        this.scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null)));
        this.renderLock = MutexKt.Mutex$default(false, 1, null);
        this.pageCount = new AtomicInteger(pdfRenderer.getPageCount());
        this.openPages = new ConcurrentHashMap<>();
        this.renderJobs = new ConcurrentHashMap<>();
        this.pageDimensionCache = new LinkedHashMap();
    }

    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J.\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0086@¢\u0006\u0002\u0010\u0016J\u000e\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0019J\u0010\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u0013H\u0002R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0013X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0013X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Lcom/rajat/pdfviewer/PdfRendererCore$Companion;", "", "<init>", "()V", "enableDebugMetrics", "", "getEnableDebugMetrics", "()Z", "setEnableDebugMetrics", "(Z)V", "prefetchDistance", "", "create", "Lcom/rajat/pdfviewer/PdfRendererCore;", PlaceFields.CONTEXT, "Landroid/content/Context;", "fileDescriptor", "Landroid/os/ParcelFileDescriptor;", "cacheIdentifier", "", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Lcom/rajat/pdfviewer/util/CacheStrategy;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getFileDescriptor", "file", "Ljava/io/File;", "getCacheIdentifierFromFile", "sanitizeFilePath", "filePath", "LOG_TAG", "METRICS_TAG", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean getEnableDebugMetrics() {
            return PdfRendererCore.enableDebugMetrics;
        }

        public final void setEnableDebugMetrics(boolean z) {
            PdfRendererCore.enableDebugMetrics = z;
        }

        public final Object create(Context context, ParcelFileDescriptor parcelFileDescriptor, String str, CacheStrategy cacheStrategy, Continuation<? super PdfRendererCore> continuation) {
            return BuildersKt.withContext(Dispatchers.getIO(), new PdfRendererCore$Companion$create$2(parcelFileDescriptor, context, str, cacheStrategy, null), continuation);
        }

        public final ParcelFileDescriptor getFileDescriptor(File file) {
            Intrinsics.checkNotNullParameter(file, "file");
            String path = file.getPath();
            Intrinsics.checkNotNullExpressionValue(path, "getPath(...)");
            ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(new File(sanitizeFilePath(path)), SQLiteDatabase.CREATE_IF_NECESSARY);
            Intrinsics.checkNotNullExpressionValue(parcelFileDescriptorOpen, "open(...)");
            return parcelFileDescriptorOpen;
        }

        public final String getCacheIdentifierFromFile(File file) {
            Intrinsics.checkNotNullParameter(file, "file");
            return file.getName().toString();
        }

        private final String sanitizeFilePath(String filePath) {
            try {
                return (Build.VERSION.SDK_INT < 26 || Files.exists(Paths.get(filePath, new String[0]), new LinkOption[0])) ? filePath : "";
            } catch (Exception unused) {
                return "";
            }
        }
    }

    public final int getPageCount() {
        Integer numValueOf = Integer.valueOf(this.pageCount.get());
        numValueOf.intValue();
        if (!this.isRendererOpen) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        return 0;
    }

    public final Object getBitmapFromCache(int i, Continuation<? super Bitmap> continuation) {
        return this.cacheManager.getBitmapFromCache(i, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object addBitmapToMemoryCache(int i, Bitmap bitmap, Continuation<? super Unit> continuation) {
        Object objAddBitmapToCache = this.cacheManager.addBitmapToCache(i, bitmap, continuation);
        return objAddBitmapToCache == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objAddBitmapToCache : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object pageExistInCache(int i, Continuation<? super Boolean> continuation) {
        return this.cacheManager.pageExistsInCache(i, continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void renderPage$default(PdfRendererCore pdfRendererCore, int i, Bitmap bitmap, Function3 function3, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            function3 = null;
        }
        pdfRendererCore.renderPage(i, bitmap, function3);
    }

    public final void renderPage(int pageNo, Bitmap bitmap, Function3<? super Boolean, ? super Integer, ? super Bitmap, Unit> onBitmapReady) {
        Intrinsics.checkNotNullParameter(bitmap, "bitmap");
        System.nanoTime();
        if (pageNo >= 0 && pageNo < getPageCount()) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C07381(pageNo, onBitmapReady, bitmap, null), 3, null);
            return;
        }
        Log.w(METRICS_TAG, "⚠️ Skipped invalid render for page " + pageNo);
        if (onBitmapReady != null) {
            onBitmapReady.invoke(false, Integer.valueOf(pageNo), null);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$renderPage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$renderPage$1", f = "PdfRendererCore.kt", i = {0}, l = {105, 107}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
    static final class C07381 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Bitmap $bitmap;
        final /* synthetic */ Function3<Boolean, Integer, Bitmap, Unit> $onBitmapReady;
        final /* synthetic */ int $pageNo;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C07381(int i, Function3<? super Boolean, ? super Integer, ? super Bitmap, Unit> function3, Bitmap bitmap, Continuation<? super C07381> continuation) {
            super(2, continuation);
            this.$pageNo = i;
            this.$onBitmapReady = function3;
            this.$bitmap = bitmap;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C07381 c07381 = PdfRendererCore.this.new C07381(this.$pageNo, this.$onBitmapReady, this.$bitmap, continuation);
            c07381.L$0 = obj;
            return c07381;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07381) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0062, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfRendererCore.C07381.C01821(r11.$onBitmapReady, r11.$pageNo, r12, null), r11) == r0) goto L17;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r12) {
            /*
                Method dump skipped, instruction units count: 201
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererCore.C07381.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$renderPage$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PdfRendererCore.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$renderPage$1$1", f = "PdfRendererCore.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C01821 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Integer>, Object> {
            final /* synthetic */ Bitmap $cachedBitmap;
            final /* synthetic */ Function3<Boolean, Integer, Bitmap, Unit> $onBitmapReady;
            final /* synthetic */ int $pageNo;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            C01821(Function3<? super Boolean, ? super Integer, ? super Bitmap, Unit> function3, int i, Bitmap bitmap, Continuation<? super C01821> continuation) {
                super(2, continuation);
                this.$onBitmapReady = function3;
                this.$pageNo = i;
                this.$cachedBitmap = bitmap;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01821(this.$onBitmapReady, this.$pageNo, this.$cachedBitmap, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Integer> continuation) {
                return ((C01821) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                Function3<Boolean, Integer, Bitmap, Unit> function3 = this.$onBitmapReady;
                if (function3 != null) {
                    function3.invoke(Boxing.boxBoolean(true), Boxing.boxInt(this.$pageNo), this.$cachedBitmap);
                }
                return Boxing.boxInt(Log.d(PdfRendererCore.LOG_TAG, "Page " + this.$pageNo + " loaded from cache"));
            }
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$renderPage$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PdfRendererCore.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$renderPage$1$2", f = "PdfRendererCore.kt", i = {0, 0, 0, 1, 1, 1}, l = {310, 131, 139}, m = "invokeSuspend", n = {"success", "renderedBitmap", "$this$withLock_u24default$iv", "success", "renderedBitmap", "$this$withLock_u24default$iv"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2"})
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Bitmap $bitmap;
            final /* synthetic */ Function3<Boolean, Integer, Bitmap, Unit> $onBitmapReady;
            final /* synthetic */ int $pageNo;
            int I$0;
            Object L$0;
            Object L$1;
            Object L$2;
            Object L$3;
            Object L$4;
            int label;
            final /* synthetic */ PdfRendererCore this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            AnonymousClass2(PdfRendererCore pdfRendererCore, int i, Bitmap bitmap, Function3<? super Boolean, ? super Integer, ? super Bitmap, Unit> function3, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = pdfRendererCore;
                this.$pageNo = i;
                this.$bitmap = bitmap;
                this.$onBitmapReady = function3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$pageNo, this.$bitmap, this.$onBitmapReady, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Code duplicated, block: B:39:0x00f3 A[Catch: all -> 0x003a, PHI: r8 r10 r12
  0x00f3: PHI (r8v6 kotlinx.coroutines.sync.Mutex) = (r8v3 kotlinx.coroutines.sync.Mutex), (r8v3 kotlinx.coroutines.sync.Mutex), (r8v7 kotlinx.coroutines.sync.Mutex) binds: [B:23:0x009c, B:28:0x00aa, B:35:0x00cc] A[DONT_GENERATE, DONT_INLINE]
  0x00f3: PHI (r10v7 kotlin.jvm.internal.Ref$ObjectRef) = 
  (r10v2 kotlin.jvm.internal.Ref$ObjectRef)
  (r10v2 kotlin.jvm.internal.Ref$ObjectRef)
  (r10v10 kotlin.jvm.internal.Ref$ObjectRef)
 binds: [B:23:0x009c, B:28:0x00aa, B:35:0x00cc] A[DONT_GENERATE, DONT_INLINE]
  0x00f3: PHI (r12v3 kotlin.jvm.internal.Ref$BooleanRef) = 
  (r12v2 kotlin.jvm.internal.Ref$BooleanRef)
  (r12v2 kotlin.jvm.internal.Ref$BooleanRef)
  (r12v5 kotlin.jvm.internal.Ref$BooleanRef)
 binds: [B:23:0x009c, B:28:0x00aa, B:35:0x00cc] A[DONT_GENERATE, DONT_INLINE], TRY_LEAVE, TryCatch #2 {all -> 0x003a, blocks: (B:11:0x0035, B:34:0x00c8, B:39:0x00f3, B:38:0x00d3, B:22:0x0098, B:24:0x009e, B:30:0x00ad), top: B:51:0x000e }] */
            /* JADX WARN: Code restructure failed: missing block: B:41:0x011f, code lost:
            
                if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfRendererCore.C07381.AnonymousClass2.C01832(r16.$onBitmapReady, r11, r16.$pageNo, r13, null), r16) == r3) goto L42;
             */
            /* JADX WARN: Multi-variable type inference failed */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public final java.lang.Object invokeSuspend(java.lang.Object r17) {
                /*
                    Method dump skipped, instruction units count: 297
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererCore.C07381.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
            }

            /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$renderPage$1$2$2, reason: invalid class name and collision with other inner class name */
            /* JADX INFO: compiled from: PdfRendererCore.kt */
            @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
            @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$renderPage$1$2$2", f = "PdfRendererCore.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
            static final class C01832 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                final /* synthetic */ Function3<Boolean, Integer, Bitmap, Unit> $onBitmapReady;
                final /* synthetic */ int $pageNo;
                final /* synthetic */ Ref.ObjectRef<Bitmap> $renderedBitmap;
                final /* synthetic */ Ref.BooleanRef $success;
                int label;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                C01832(Function3<? super Boolean, ? super Integer, ? super Bitmap, Unit> function3, Ref.BooleanRef booleanRef, int i, Ref.ObjectRef<Bitmap> objectRef, Continuation<? super C01832> continuation) {
                    super(2, continuation);
                    this.$onBitmapReady = function3;
                    this.$success = booleanRef;
                    this.$pageNo = i;
                    this.$renderedBitmap = objectRef;
                }

                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                    return new C01832(this.$onBitmapReady, this.$success, this.$pageNo, this.$renderedBitmap, continuation);
                }

                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                    return ((C01832) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                }

                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                public final Object invokeSuspend(Object obj) {
                    IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    if (this.label != 0) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    Function3<Boolean, Integer, Bitmap, Unit> function3 = this.$onBitmapReady;
                    if (function3 != null) {
                        function3.invoke(Boxing.boxBoolean(this.$success.element), Boxing.boxInt(this.$pageNo), this.$renderedBitmap.element);
                    }
                    return Unit.INSTANCE;
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$preloadPageDimensions$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$preloadPageDimensions$1", f = "PdfRendererCore.kt", i = {0}, l = {162}, m = "invokeSuspend", n = {"pageNo"}, s = {"I$0"})
    static final class C07371 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int I$0;
        int I$1;
        int label;

        C07371(Continuation<? super C07371> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfRendererCore.this.new C07371(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07371) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:10:0x0029  */
        /* JADX WARN: Code duplicated, block: B:12:0x0039  */
        /* JADX WARN: Code duplicated, block: B:14:0x004f A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:16:0x0052  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:11:0x0037 -> B:15:0x0050). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:13:0x004d -> B:15:0x0050). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:16:0x0052
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 1
                if (r1 == 0) goto L1b
                if (r1 != r2) goto L13
                int r1 = r6.I$1
                int r3 = r6.I$0
                kotlin.ResultKt.throwOnFailure(r7)
                goto L50
            L13:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1b:
                kotlin.ResultKt.throwOnFailure(r7)
                com.rajat.pdfviewer.PdfRendererCore r7 = com.rajat.pdfviewer.PdfRendererCore.this
                int r7 = r7.getPageCount()
                r1 = 0
                r3 = r1
                r1 = r7
            L27:
                if (r3 >= r1) goto L52
                com.rajat.pdfviewer.PdfRendererCore r7 = com.rajat.pdfviewer.PdfRendererCore.this
                java.util.Map r7 = com.rajat.pdfviewer.PdfRendererCore.access$getPageDimensionCache$p(r7)
                java.lang.Integer r4 = kotlin.coroutines.jvm.internal.Boxing.boxInt(r3)
                boolean r7 = r7.containsKey(r4)
                if (r7 != 0) goto L50
                com.rajat.pdfviewer.PdfRendererCore r7 = com.rajat.pdfviewer.PdfRendererCore.this
                com.rajat.pdfviewer.PdfRendererCore$preloadPageDimensions$1$$ExternalSyntheticLambda0 r4 = new com.rajat.pdfviewer.PdfRendererCore$preloadPageDimensions$1$$ExternalSyntheticLambda0
                r4.<init>()
                r5 = r6
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r6.I$0 = r3
                r6.I$1 = r1
                r6.label = r2
                java.lang.Object r7 = com.rajat.pdfviewer.PdfRendererCore.access$withPdfPage(r7, r3, r4, r5)
                if (r7 != r0) goto L50
                return r0
            L50:
                int r3 = r3 + r2
                goto L27
            L52:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererCore.C07371.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$0(PdfRendererCore pdfRendererCore, int i, PdfRenderer.Page page) {
            pdfRendererCore.pageDimensionCache.put(Integer.valueOf(i), new Size(page.getWidth(), page.getHeight()));
            return Unit.INSTANCE;
        }
    }

    public final void preloadPageDimensions() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C07371(null), 3, null);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$schedulePrefetch$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$schedulePrefetch$1", f = "PdfRendererCore.kt", i = {}, l = {173, 174}, m = "invokeSuspend", n = {}, s = {})
    static final class C07391 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $currentPage;
        final /* synthetic */ int $direction;
        final /* synthetic */ int $height;
        final /* synthetic */ int $width;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07391(int i, int i2, int i3, int i4, Continuation<? super C07391> continuation) {
            super(2, continuation);
            this.$currentPage = i;
            this.$width = i2;
            this.$height = i3;
            this.$direction = i4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfRendererCore.this.new C07391(this.$currentPage, this.$width, this.$height, this.$direction, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07391) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x0042, code lost:
        
            if (r9.this$0.prefetchPagesAround(r9.$currentPage, r9.$width, r9.$height, r9.$direction, r9) == r0) goto L15;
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
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r10)
                goto L45
            L12:
                java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r10.<init>(r0)
                throw r10
            L1a:
                kotlin.ResultKt.throwOnFailure(r10)
                goto L2f
            L1e:
                kotlin.ResultKt.throwOnFailure(r10)
                r10 = r9
                kotlin.coroutines.Continuation r10 = (kotlin.coroutines.Continuation) r10
                r9.label = r3
                r3 = 100
                java.lang.Object r10 = kotlinx.coroutines.DelayKt.delay(r3, r10)
                if (r10 != r0) goto L2f
                goto L44
            L2f:
                com.rajat.pdfviewer.PdfRendererCore r3 = com.rajat.pdfviewer.PdfRendererCore.this
                int r4 = r9.$currentPage
                int r5 = r9.$width
                int r6 = r9.$height
                int r7 = r9.$direction
                r8 = r9
                kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
                r9.label = r2
                java.lang.Object r10 = com.rajat.pdfviewer.PdfRendererCore.access$prefetchPagesAround(r3, r4, r5, r6, r7, r8)
                if (r10 != r0) goto L45
            L44:
                return r0
            L45:
                kotlin.Unit r10 = kotlin.Unit.INSTANCE
                return r10
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererCore.C07391.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public final void schedulePrefetch(int currentPage, int width, int height, int direction) {
        Job job = this.prefetchJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.prefetchJob = BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C07391(currentPage, width, height, direction, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:33:0x00dc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:34:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:37:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x00dd -> B:35:0x00e3). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object prefetchPagesAround(int r18, int r19, int r20, int r21, kotlin.coroutines.Continuation<? super kotlin.Unit> r22) {
        /*
            Method dump skipped, instruction units count: 354
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererCore.prefetchPagesAround(int, int, int, int, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void getPageDimensionsAsync(int pageNo, Function1<? super Size, Unit> callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        Size size = this.pageDimensionCache.get(Integer.valueOf(pageNo));
        if (size == null) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass2(pageNo, callback, null), 3, null);
        } else {
            callback.invoke(size);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2, reason: invalid class name */
    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2", f = "PdfRendererCore.kt", i = {}, l = {UCharacter.UnicodeBlock.MIAO_ID, UCharacter.UnicodeBlock.TAKRI_ID}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function1<Size, Unit> $callback;
        final /* synthetic */ int $pageNo;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(int i, Function1<? super Size, Unit> function1, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$pageNo = i;
            this.$callback = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfRendererCore.this.new AnonymousClass2(this.$pageNo, this.$callback, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:17:0x0058, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfRendererCore.AnonymousClass2.AnonymousClass1(r6.$callback, r7, null), r6) == r0) goto L18;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r7)
                goto L5b
            L12:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1a:
                kotlin.ResultKt.throwOnFailure(r7)
                goto L36
            L1e:
                kotlin.ResultKt.throwOnFailure(r7)
                com.rajat.pdfviewer.PdfRendererCore r7 = com.rajat.pdfviewer.PdfRendererCore.this
                int r1 = r6.$pageNo
                com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2$$ExternalSyntheticLambda0 r4 = new com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2$$ExternalSyntheticLambda0
                r4.<init>()
                r5 = r6
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r6.label = r3
                java.lang.Object r7 = com.rajat.pdfviewer.PdfRendererCore.access$withPdfPage(r7, r1, r4, r5)
                if (r7 != r0) goto L36
                goto L5a
            L36:
                android.util.Size r7 = (android.util.Size) r7
                if (r7 != 0) goto L3f
                android.util.Size r7 = new android.util.Size
                r7.<init>(r3, r3)
            L3f:
                kotlinx.coroutines.MainCoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2$1 r3 = new com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2$1
                kotlin.jvm.functions.Function1<android.util.Size, kotlin.Unit> r4 = r6.$callback
                r5 = 0
                r3.<init>(r4, r7, r5)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r7 = r6
                kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7
                r6.label = r2
                java.lang.Object r7 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r7)
                if (r7 != r0) goto L5b
            L5a:
                return r0
            L5b:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererCore.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Size invokeSuspend$lambda$1(PdfRendererCore pdfRendererCore, int i, PdfRenderer.Page page) {
            Size size = new Size(page.getWidth(), page.getHeight());
            pdfRendererCore.pageDimensionCache.put(Integer.valueOf(i), size);
            return size;
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: PdfRendererCore.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$getPageDimensionsAsync$2$1", f = "PdfRendererCore.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Function1<Size, Unit> $callback;
            final /* synthetic */ Size $size;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            AnonymousClass1(Function1<? super Size, Unit> function1, Size size, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$callback = function1;
                this.$size = size;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$callback, this.$size, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$callback.invoke(this.$size);
                return Unit.INSTANCE;
            }
        }
    }

    public final long averageRenderTime() {
        int i = this.totalPagesRendered;
        if (i == 0) {
            return 0L;
        }
        return this.totalRenderTime / ((long) i);
    }

    public final Pair<Integer, Long> slowestPageInfo() {
        Integer num = this.slowestPage;
        if (num != null) {
            return TuplesKt.to(Integer.valueOf(num.intValue()), Long.valueOf(this.slowestRenderTime));
        }
        return null;
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererCore$withPdfPage$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererCore.kt */
    @Metadata(d1 = {"\u0000\b\n\u0002\b\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u0001H\u0001\"\u0004\b\u0000\u0010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "T", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererCore$withPdfPage$2", f = "PdfRendererCore.kt", i = {0}, l = {310}, m = "invokeSuspend", n = {"$this$withLock_u24default$iv"}, s = {"L$0"})
    static final class C07402<T> extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super T>, Object> {
        final /* synthetic */ Function1<PdfRenderer.Page, T> $block;
        final /* synthetic */ int $pageNo;
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C07402(int i, Function1<? super PdfRenderer.Page, ? extends T> function1, Continuation<? super C07402> continuation) {
            super(2, continuation);
            this.$pageNo = i;
            this.$block = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfRendererCore.this.new C07402(this.$pageNo, this.$block, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super T> continuation) {
            return ((C07402) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Mutex mutex;
            PdfRendererCore pdfRendererCore;
            int i;
            Function1 function1;
            Object objInvoke;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                mutex = PdfRendererCore.this.renderLock;
                PdfRendererCore pdfRendererCore2 = PdfRendererCore.this;
                int i3 = this.$pageNo;
                Function1<PdfRenderer.Page, T> function2 = this.$block;
                this.L$0 = mutex;
                this.L$1 = pdfRendererCore2;
                this.L$2 = function2;
                this.I$0 = i3;
                this.label = 1;
                if (mutex.lock(null, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                pdfRendererCore = pdfRendererCore2;
                i = i3;
                function1 = function2;
            } else {
                if (i2 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i = this.I$0;
                function1 = (Function1) this.L$2;
                pdfRendererCore = (PdfRendererCore) this.L$1;
                mutex = (Mutex) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            try {
                if (pdfRendererCore.isRendererOpen) {
                    if (Build.VERSION.SDK_INT <= 34) {
                        pdfRendererCore.closeAllOpenPages();
                    }
                    try {
                        PdfRenderer.Page pageOpenPage = pdfRendererCore.pdfRenderer.openPage(i);
                        Intrinsics.checkNotNullExpressionValue(pageOpenPage, "openPage(...)");
                        PdfRenderer.Page page = pageOpenPage;
                        try {
                            objInvoke = function1.invoke(page);
                            AutoCloseableKt.closeFinally(page, null);
                            mutex.unlock(null);
                            return objInvoke;
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                AutoCloseableKt.closeFinally(page, th);
                                throw th2;
                            }
                        }
                    } catch (Exception e) {
                        Log.e(PdfRendererCore.LOG_TAG, "withPdfPage error: " + e.getMessage(), e);
                        objInvoke = null;
                    }
                } else {
                    mutex.unlock(null);
                    return null;
                }
            } catch (Throwable th3) {
                mutex.unlock(null);
                throw th3;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final <T> Object withPdfPage(int i, Function1<? super PdfRenderer.Page, ? extends T> function1, Continuation<? super T> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C07402(i, function1, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PdfRenderer.Page openPageSafely(int pageNo) {
        if (!this.isRendererOpen) {
            return null;
        }
        if (Build.VERSION.SDK_INT <= 34) {
            closeAllOpenPages();
        }
        PdfRenderer.Page page = this.openPages.get(Integer.valueOf(pageNo));
        if (page != null) {
            return page;
        }
        try {
            PdfRenderer.Page pageOpenPage = this.pdfRenderer.openPage(pageNo);
            Intrinsics.checkNotNullExpressionValue(pageOpenPage, "openPage(...)");
            this.openPages.put(Integer.valueOf(pageNo), pageOpenPage);
            if (Build.VERSION.SDK_INT >= 34 && this.openPages.size() > 5) {
                Set<Integer> setKeySet = this.openPages.keySet();
                Intrinsics.checkNotNullExpressionValue(setKeySet, "<get-keys>(...)");
                Integer num = (Integer) CollectionsKt.minOrNull((Iterable) setKeySet);
                if (num != null) {
                    PdfRenderer.Page pageRemove = this.openPages.remove(Integer.valueOf(num.intValue()));
                    if (pageRemove != null) {
                        pageRemove.close();
                    }
                }
            }
            return pageOpenPage;
        } catch (Exception e) {
            Log.e("PDF_OPEN_TRACKER", "Error opening page " + pageNo + ": " + e.getMessage(), e);
            return null;
        }
    }

    public final void cancelRender(int pageNo) {
        Job job = this.renderJobs.get(Integer.valueOf(pageNo));
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.renderJobs.remove(Integer.valueOf(pageNo));
    }

    public final void cancelPrefetch() {
        Job job = this.prefetchJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeAllOpenPages() {
        Iterator<Map.Entry<Integer, PdfRenderer.Page>> it2 = this.openPages.entrySet().iterator();
        while (it2.hasNext()) {
            Map.Entry<Integer, PdfRenderer.Page> next = it2.next();
            try {
                try {
                    next.getValue().close();
                } catch (IllegalStateException e) {
                    Log.e(LOG_TAG, "Page " + next.getKey().intValue() + " was already closed", e);
                }
                it2.remove();
            } catch (Throwable th) {
                it2.remove();
                throw th;
            }
        }
    }

    public final void closePdfRender() {
        Object objM7735constructorimpl;
        Object objM7735constructorimpl2;
        if (this.isRendererOpen) {
            Log.d(LOG_TAG, "Closing PdfRenderer and releasing resources.");
            JobKt__JobKt.cancelChildren$default(this.scope.getCoroutineContext(), (CancellationException) null, 1, (Object) null);
            closeAllOpenPages();
            try {
                Result.Companion companion = Result.INSTANCE;
                PdfRendererCore pdfRendererCore = this;
                this.pdfRenderer.close();
                objM7735constructorimpl = Result.m7735constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM7735constructorimpl = Result.m7735constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM7738exceptionOrNullimpl = Result.m7738exceptionOrNullimpl(objM7735constructorimpl);
            if (thM7738exceptionOrNullimpl != null) {
                Log.e(LOG_TAG, "Error closing PdfRenderer: " + thM7738exceptionOrNullimpl.getMessage(), thM7738exceptionOrNullimpl);
            }
            try {
                Result.Companion companion3 = Result.INSTANCE;
                PdfRendererCore pdfRendererCore2 = this;
                this.fileDescriptor.close();
                objM7735constructorimpl2 = Result.m7735constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM7735constructorimpl2 = Result.m7735constructorimpl(ResultKt.createFailure(th2));
            }
            Throwable thM7738exceptionOrNullimpl2 = Result.m7738exceptionOrNullimpl(objM7735constructorimpl2);
            if (thM7738exceptionOrNullimpl2 != null) {
                Log.e(LOG_TAG, "Error closing file descriptor: " + thM7738exceptionOrNullimpl2.getMessage(), thM7738exceptionOrNullimpl2);
            }
            this.isRendererOpen = false;
        }
    }

    public final Object renderPageAsync(int i, int i2, int i3, Continuation<? super Bitmap> continuation) {
        CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(continuation), 1);
        cancellableContinuationImpl.initCancellability();
        final CancellableContinuationImpl cancellableContinuationImpl2 = cancellableContinuationImpl;
        final Bitmap bitmap$default = CommonUtils.Companion.BitmapPool.getBitmap$default(CommonUtils.Companion.BitmapPool.INSTANCE, i2, i3, null, 4, null);
        renderPage(i, bitmap$default, new Function3<Boolean, Integer, Bitmap, Unit>() { // from class: com.rajat.pdfviewer.PdfRendererCore$renderPageAsync$2$1
            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(Boolean bool, Integer num, Bitmap bitmap) {
                invoke(bool.booleanValue(), num.intValue(), bitmap);
                return Unit.INSTANCE;
            }

            public final void invoke(boolean z, int i4, Bitmap bitmap) {
                if (z) {
                    CancellableContinuation<Bitmap> cancellableContinuation = cancellableContinuationImpl2;
                    if (bitmap == null) {
                        bitmap = bitmap$default;
                    }
                    cancellableContinuation.resume(bitmap, (Function1<? super Throwable, Unit>) null);
                    return;
                }
                CommonUtils.Companion.BitmapPool.INSTANCE.recycleBitmap(bitmap$default);
                cancellableContinuationImpl2.resume((Bitmap) null, (Function1<? super Throwable, Unit>) null);
            }
        });
        Object result = cancellableContinuationImpl.getResult();
        if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return result;
    }
}
