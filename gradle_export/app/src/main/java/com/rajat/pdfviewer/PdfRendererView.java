package com.rajat.pdfviewer;

import android.app.Activity;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleObserver;
import androidx.recyclerview.widget.DefaultItemAnimator;
import androidx.recyclerview.widget.DividerItemDecoration;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.facebook.internal.ServerProtocol;
import com.facebook.places.model.PlaceFields;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.TimedUndoAdapter;
import com.rajat.pdfviewer.util.CacheManager;
import com.rajat.pdfviewer.util.CacheStrategy;
import it.feio.android.simplegallery.GalleryPagerFragment;
import java.io.File;
import java.util.Iterator;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.IntIterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import org.apache.http.HttpStatus;

/* JADX INFO: compiled from: PdfRendererView.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000Ö\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0007\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u00002\u00020\u00012\u00020\u0002:\u0002tuB'\b\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\u0006\u0010;\u001a\u00020\u0010J\u0006\u0010<\u001a\u00020=J\u001a\u0010A\u001a\u00020**\u00020\u00002\u0006\u0010\u0003\u001a\u00020\u0004H\u0086@¢\u0006\u0002\u0010BJ2\u0010C\u001a\u00020*2\u0006\u0010D\u001a\u00020E2\b\b\u0002\u0010F\u001a\u00020G2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020K2\b\b\u0002\u0010\u0011\u001a\u00020\u0012J\u0018\u0010L\u001a\u00020*2\u0006\u0010M\u001a\u00020N2\b\b\u0002\u0010\u0011\u001a\u00020\u0012J\u000e\u0010O\u001a\u00020*2\u0006\u0010P\u001a\u00020QJ\u0010\u0010R\u001a\u00020*2\u0006\u0010S\u001a\u00020\fH\u0002J\"\u0010T\u001a\u00020*2\u0006\u0010U\u001a\u00020\b2\b\b\u0002\u0010V\u001a\u00020\u00102\b\b\u0002\u0010W\u001a\u00020XJ\b\u0010Y\u001a\u00020*H\u0002J\u0010\u0010Z\u001a\u00020*2\u0006\u0010[\u001a\u00020\bH\u0002J\u001a\u0010\\\u001a\u00020*2\b\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010]\u001a\u00020\bH\u0002J\u0010\u0010^\u001a\u00020*2\u0006\u0010_\u001a\u00020`H\u0002J\b\u0010a\u001a\u00020*H\u0002J\u0006\u0010b\u001a\u00020*J\u0018\u0010c\u001a\u0004\u0018\u00010d2\u0006\u0010e\u001a\u00020\bH\u0082@¢\u0006\u0002\u0010fJ\u0014\u0010g\u001a\b\u0012\u0004\u0012\u00020d0hH\u0086@¢\u0006\u0002\u0010iJ\u000e\u0010j\u001a\u00020*2\u0006\u0010k\u001a\u00020\u0010J\b\u0010l\u001a\u00020\u0010H\u0007J\b\u0010m\u001a\u00020*H\u0002J\b\u0010n\u001a\u00020*H\u0014J\b\u0010o\u001a\u00020pH\u0014J\u0012\u0010q\u001a\u00020*2\b\u0010r\u001a\u0004\u0018\u00010pH\u0014J\u0006\u0010s\u001a\u00020\bR\u000e\u0010\u000b\u001a\u00020\fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\"\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0004\n\u0002\u0010#R\u000e\u0010$\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010(\u001a\n\u0012\u0004\u0012\u00020*\u0018\u00010)X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010/\u001a\u0004\u0018\u000100X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b1\u00102\"\u0004\b3\u00104R\u001c\u00105\u001a\u0004\u0018\u000106X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b7\u00108\"\u0004\b9\u0010:R\u0011\u0010>\u001a\u00020\b8F¢\u0006\u0006\u001a\u0004\b?\u0010@¨\u0006v"}, d2 = {"Lcom/rajat/pdfviewer/PdfRendererView;", "Landroid/widget/FrameLayout;", "Landroidx/lifecycle/LifecycleObserver;", PlaceFields.CONTEXT, "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "defStyleAttr", "", "<init>", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "pdfRendererCore", "Lcom/rajat/pdfviewer/PdfRendererCore;", "pdfViewAdapter", "Lcom/rajat/pdfviewer/PdfViewAdapter;", "pdfRendererCoreInitialised", "", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "recyclerView", "Lcom/rajat/pdfviewer/PinchZoomRecyclerView;", "getRecyclerView", "()Lcom/rajat/pdfviewer/PinchZoomRecyclerView;", "setRecyclerView", "(Lcom/rajat/pdfviewer/PinchZoomRecyclerView;)V", "pageNo", "Landroid/widget/TextView;", "divider", "Landroid/graphics/drawable/Drawable;", "pageMargin", "Landroid/graphics/Rect;", "positionToUseForState", "restoredScrollPosition", "lastDy", "pendingJumpPage", "Ljava/lang/Integer;", "showDivider", "isZoomEnabled", "enableLoadingForPages", "disableScreenshots", "postInitializationAction", "Lkotlin/Function0;", "", "viewJob", "Lkotlinx/coroutines/CompletableJob;", "viewScope", "Lkotlinx/coroutines/CoroutineScope;", "zoomListener", "Lcom/rajat/pdfviewer/PdfRendererView$ZoomListener;", "getZoomListener", "()Lcom/rajat/pdfviewer/PdfRendererView$ZoomListener;", "setZoomListener", "(Lcom/rajat/pdfviewer/PdfRendererView$ZoomListener;)V", "statusListener", "Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;", "getStatusListener", "()Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;", "setStatusListener", "(Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;)V", "isZoomedIn", "getZoomScale", "", "totalPageCount", "getTotalPageCount", "()I", "clearCache", "(Lcom/rajat/pdfviewer/PdfRendererView;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "initWithUrl", "url", "", "headers", "Lcom/rajat/pdfviewer/HeaderData;", "lifecycleCoroutineScope", "Landroidx/lifecycle/LifecycleCoroutineScope;", "lifecycle", "Landroidx/lifecycle/Lifecycle;", "initWithFile", "file", "Ljava/io/File;", "initWithUri", "uri", "Landroid/net/Uri;", "initializeRenderer", "renderer", "jumpToPage", "pageNumber", "smoothScroll", "delayMillis", "", "forceUpdatePageNumber", "updatePageNumberDisplay", "position", "getAttrs", "defStyle", "setTypeArray", "typedArray", "Landroid/content/res/TypedArray;", "applyScreenshotSecurity", "closePdfRender", "getBitmapByPage", "Landroid/graphics/Bitmap;", GalleryPagerFragment.ARG_PAGE, "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getLoadedBitmaps", "", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "setZoomEnabled", "zoomEnabled", "getZoomEnabled", "preloadCacheIntoMemory", "onDetachedFromWindow", "onSaveInstanceState", "Landroid/os/Parcelable;", "onRestoreInstanceState", ServerProtocol.DIALOG_PARAM_STATE, "getScrollDirection", "StatusCallBack", "ZoomListener", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PdfRendererView extends FrameLayout implements LifecycleObserver {
    public static final int $stable = 8;
    private CacheStrategy cacheStrategy;
    private boolean disableScreenshots;
    private Drawable divider;
    private boolean enableLoadingForPages;
    private boolean isZoomEnabled;
    private int lastDy;
    private Rect pageMargin;
    private TextView pageNo;
    private PdfRendererCore pdfRendererCore;
    private boolean pdfRendererCoreInitialised;
    private PdfViewAdapter pdfViewAdapter;
    private Integer pendingJumpPage;
    private int positionToUseForState;
    private Function0<Unit> postInitializationAction;
    public PinchZoomRecyclerView recyclerView;
    private int restoredScrollPosition;
    private boolean showDivider;
    private StatusCallBack statusListener;
    private CompletableJob viewJob;
    private final CoroutineScope viewScope;
    private ZoomListener zoomListener;

    /* JADX INFO: compiled from: PdfRendererView.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0003\n\u0002\b\u0006\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016J'\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\b\u0010\t\u001a\u0004\u0018\u00010\bH\u0016¢\u0006\u0002\u0010\nJ\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\f\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J\u0018\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u0013\u001a\u00020\u0006H\u0016J\b\u0010\u0014\u001a\u00020\u0003H\u0016J\b\u0010\u0015\u001a\u00020\u0003H\u0016¨\u0006\u0016"}, d2 = {"Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;", "", "onPdfLoadStart", "", "onPdfLoadProgress", "progress", "", "downloadedBytes", "", "totalBytes", "(IJLjava/lang/Long;)V", "onPdfLoadSuccess", "absolutePath", "", "onError", "error", "", "onPageChanged", "currentPage", "totalPage", "onPdfRenderStart", "onPdfRenderSuccess", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public interface StatusCallBack {

        /* JADX INFO: compiled from: PdfRendererView.kt */
        @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
        public static final class DefaultImpls {
            public static void onError(StatusCallBack statusCallBack, Throwable error) {
                Intrinsics.checkNotNullParameter(error, "error");
            }

            public static void onPageChanged(StatusCallBack statusCallBack, int i, int i2) {
            }

            public static void onPdfLoadProgress(StatusCallBack statusCallBack, int i, long j, Long l) {
            }

            public static void onPdfLoadStart(StatusCallBack statusCallBack) {
            }

            public static void onPdfLoadSuccess(StatusCallBack statusCallBack, String absolutePath) {
                Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
            }

            public static void onPdfRenderStart(StatusCallBack statusCallBack) {
            }

            public static void onPdfRenderSuccess(StatusCallBack statusCallBack) {
            }
        }

        void onError(Throwable error);

        void onPageChanged(int currentPage, int totalPage);

        void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes);

        void onPdfLoadStart();

        void onPdfLoadSuccess(String absolutePath);

        void onPdfRenderStart();

        void onPdfRenderSuccess();
    }

    /* JADX INFO: compiled from: PdfRendererView.kt */
    @Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0000\bf\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H&¨\u0006\b"}, d2 = {"Lcom/rajat/pdfviewer/PdfRendererView$ZoomListener;", "", "onZoomChanged", "", "isZoomedIn", "", "scale", "", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public interface ZoomListener {
        void onZoomChanged(boolean isZoomedIn, float scale);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$getLoadedBitmaps$1, reason: invalid class name */
    /* JADX INFO: compiled from: PdfRendererView.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView", f = "PdfRendererView.kt", i = {0}, l = {HttpStatus.SC_METHOD_NOT_ALLOWED}, m = "getLoadedBitmaps", n = {"destination$iv$iv"}, s = {"L$0"})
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
            return PdfRendererView.this.getLoadedBitmaps(this);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public PdfRendererView(Context context) {
        this(context, null, 0, 6, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public PdfRendererView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    public /* synthetic */ PdfRendererView(Context context, AttributeSet attributeSet, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i2 & 2) != 0 ? null : attributeSet, (i2 & 4) != 0 ? 0 : i);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PdfRendererView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        this.cacheStrategy = CacheStrategy.MAXIMIZE_PERFORMANCE;
        this.pageMargin = new Rect(0, 0, 0, 0);
        this.positionToUseForState = -1;
        this.restoredScrollPosition = -1;
        this.showDivider = true;
        this.isZoomEnabled = true;
        CompletableJob completableJobSupervisorJob$default = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.viewJob = completableJobSupervisorJob$default;
        this.viewScope = CoroutineScopeKt.CoroutineScope(completableJobSupervisorJob$default.plus(Dispatchers.getIO()));
        getAttrs(attributeSet, i);
    }

    public final PinchZoomRecyclerView getRecyclerView() {
        PinchZoomRecyclerView pinchZoomRecyclerView = this.recyclerView;
        if (pinchZoomRecyclerView != null) {
            return pinchZoomRecyclerView;
        }
        Intrinsics.throwUninitializedPropertyAccessException("recyclerView");
        return null;
    }

    public final void setRecyclerView(PinchZoomRecyclerView pinchZoomRecyclerView) {
        Intrinsics.checkNotNullParameter(pinchZoomRecyclerView, "<set-?>");
        this.recyclerView = pinchZoomRecyclerView;
    }

    public final ZoomListener getZoomListener() {
        return this.zoomListener;
    }

    public final void setZoomListener(ZoomListener zoomListener) {
        this.zoomListener = zoomListener;
    }

    public final StatusCallBack getStatusListener() {
        return this.statusListener;
    }

    public final void setStatusListener(StatusCallBack statusCallBack) {
        this.statusListener = statusCallBack;
    }

    public final boolean isZoomedIn() {
        return this.recyclerView != null && getRecyclerView().isZoomedIn();
    }

    public final float getZoomScale() {
        if (this.recyclerView != null) {
            return getRecyclerView().getScaleFactor();
        }
        return 1.0f;
    }

    public final int getTotalPageCount() {
        PdfRendererCore pdfRendererCore = this.pdfRendererCore;
        if (pdfRendererCore == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdfRendererCore");
            pdfRendererCore = null;
        }
        return pdfRendererCore.getPageCount();
    }

    public final Object clearCache(PdfRendererView pdfRendererView, Context context, Continuation<? super Unit> continuation) {
        Object objClearCacheDir = CacheManager.INSTANCE.clearCacheDir(context, continuation);
        return objClearCacheDir == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objClearCacheDir : Unit.INSTANCE;
    }

    public static /* synthetic */ void initWithUrl$default(PdfRendererView pdfRendererView, String str, HeaderData headerData, LifecycleCoroutineScope lifecycleCoroutineScope, Lifecycle lifecycle, CacheStrategy cacheStrategy, int i, Object obj) {
        if ((i & 2) != 0) {
            headerData = new HeaderData(null, 1, null);
        }
        HeaderData headerData2 = headerData;
        if ((i & 16) != 0) {
            cacheStrategy = CacheStrategy.MAXIMIZE_PERFORMANCE;
        }
        pdfRendererView.initWithUrl(str, headerData2, lifecycleCoroutineScope, lifecycle, cacheStrategy);
    }

    public final void initWithUrl(String url, HeaderData headers, LifecycleCoroutineScope lifecycleCoroutineScope, Lifecycle lifecycle, final CacheStrategy cacheStrategy) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(lifecycleCoroutineScope, "lifecycleCoroutineScope");
        Intrinsics.checkNotNullParameter(lifecycle, "lifecycle");
        Intrinsics.checkNotNullParameter(cacheStrategy, "cacheStrategy");
        lifecycle.addObserver(this);
        this.cacheStrategy = cacheStrategy;
        Context context = getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        new PdfDownloader(lifecycleCoroutineScope, headers, url, cacheStrategy, new PdfDownloadCallback(context, new Function0() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return PdfRendererView.initWithUrl$lambda$0(this.f$0);
            }
        }, new Function3() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda7
            @Override // kotlin.jvm.functions.Function3
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                return PdfRendererView.initWithUrl$lambda$1(this.f$0, ((Integer) obj).intValue(), ((Long) obj2).longValue(), ((Long) obj3).longValue());
            }
        }, new Function1() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda8
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PdfRendererView.initWithUrl$lambda$2(this.f$0, cacheStrategy, (File) obj);
            }
        }, new Function1() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PdfRendererView.initWithUrl$lambda$3(this.f$0, (Throwable) obj);
            }
        }), null, 32, null).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initWithUrl$lambda$0(PdfRendererView pdfRendererView) {
        StatusCallBack statusCallBack = pdfRendererView.statusListener;
        if (statusCallBack != null) {
            statusCallBack.onPdfLoadStart();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initWithUrl$lambda$1(PdfRendererView pdfRendererView, int i, long j, long j2) {
        StatusCallBack statusCallBack = pdfRendererView.statusListener;
        if (statusCallBack != null) {
            statusCallBack.onPdfLoadProgress(i, j, Long.valueOf(j2));
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initWithUrl$lambda$2(PdfRendererView pdfRendererView, CacheStrategy cacheStrategy, File it2) {
        Intrinsics.checkNotNullParameter(it2, "it");
        try {
            pdfRendererView.initWithFile(it2, cacheStrategy);
            StatusCallBack statusCallBack = pdfRendererView.statusListener;
            if (statusCallBack != null) {
                String absolutePath = it2.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                statusCallBack.onPdfLoadSuccess(absolutePath);
            }
        } catch (Exception e) {
            StatusCallBack statusCallBack2 = pdfRendererView.statusListener;
            if (statusCallBack2 != null) {
                statusCallBack2.onError(e);
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initWithUrl$lambda$3(PdfRendererView pdfRendererView, Throwable it2) {
        Intrinsics.checkNotNullParameter(it2, "it");
        StatusCallBack statusCallBack = pdfRendererView.statusListener;
        if (statusCallBack != null) {
            statusCallBack.onError(it2);
        }
        return Unit.INSTANCE;
    }

    public static /* synthetic */ void initWithFile$default(PdfRendererView pdfRendererView, File file, CacheStrategy cacheStrategy, int i, Object obj) {
        if ((i & 2) != 0) {
            cacheStrategy = CacheStrategy.MAXIMIZE_PERFORMANCE;
        }
        pdfRendererView.initWithFile(file, cacheStrategy);
    }

    public final void initWithFile(File file, CacheStrategy cacheStrategy) {
        Intrinsics.checkNotNullParameter(file, "file");
        Intrinsics.checkNotNullParameter(cacheStrategy, "cacheStrategy");
        this.cacheStrategy = cacheStrategy;
        String name = file.getName();
        StatusCallBack statusCallBack = this.statusListener;
        if (statusCallBack != null) {
            statusCallBack.onPdfRenderStart();
        }
        BuildersKt__Builders_commonKt.launch$default(this.viewScope, null, null, new C07411(file, this, name, cacheStrategy, null), 3, null);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$initWithFile$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererView.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$initWithFile$1", f = "PdfRendererView.kt", i = {}, l = {160, 161, 166}, m = "invokeSuspend", n = {}, s = {})
    static final class C07411 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $cacheIdentifier;
        final /* synthetic */ CacheStrategy $cacheStrategy;
        final /* synthetic */ File $file;
        int label;
        final /* synthetic */ PdfRendererView this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07411(File file, PdfRendererView pdfRendererView, String str, CacheStrategy cacheStrategy, Continuation<? super C07411> continuation) {
            super(2, continuation);
            this.$file = file;
            this.this$0 = pdfRendererView;
            this.$cacheIdentifier = str;
            this.$cacheStrategy = cacheStrategy;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07411(this.$file, this.this$0, this.$cacheIdentifier, this.$cacheStrategy, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07411) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:25:0x008f, code lost:
        
            if (r13 == r1) goto L26;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r13) {
            /*
                r12 = this;
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r0 = r12.label
                r2 = 0
                r3 = 3
                r4 = 2
                r5 = 1
                if (r0 == 0) goto L2a
                if (r0 == r5) goto L23
                if (r0 == r4) goto L1f
                if (r0 != r3) goto L17
                kotlin.ResultKt.throwOnFailure(r13)
                goto L92
            L17:
                java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r13.<init>(r0)
                throw r13
            L1f:
                kotlin.ResultKt.throwOnFailure(r13)     // Catch: java.lang.Exception -> L27
                goto L74
            L23:
                kotlin.ResultKt.throwOnFailure(r13)     // Catch: java.lang.Exception -> L27
                goto L55
            L27:
                r0 = move-exception
                r13 = r0
                goto L77
            L2a:
                kotlin.ResultKt.throwOnFailure(r13)
                com.rajat.pdfviewer.PdfRendererCore$Companion r13 = com.rajat.pdfviewer.PdfRendererCore.INSTANCE     // Catch: java.lang.Exception -> L27
                java.io.File r0 = r12.$file     // Catch: java.lang.Exception -> L27
                android.os.ParcelFileDescriptor r8 = r13.getFileDescriptor(r0)     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererCore$Companion r6 = com.rajat.pdfviewer.PdfRendererCore.INSTANCE     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView r13 = r12.this$0     // Catch: java.lang.Exception -> L27
                android.content.Context r7 = r13.getContext()     // Catch: java.lang.Exception -> L27
                java.lang.String r13 = "getContext(...)"
                kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r7, r13)     // Catch: java.lang.Exception -> L27
                java.lang.String r9 = r12.$cacheIdentifier     // Catch: java.lang.Exception -> L27
                kotlin.jvm.internal.Intrinsics.checkNotNull(r9)     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.util.CacheStrategy r10 = r12.$cacheStrategy     // Catch: java.lang.Exception -> L27
                r11 = r12
                kotlin.coroutines.Continuation r11 = (kotlin.coroutines.Continuation) r11     // Catch: java.lang.Exception -> L27
                r12.label = r5     // Catch: java.lang.Exception -> L27
                java.lang.Object r13 = r6.create(r7, r8, r9, r10, r11)     // Catch: java.lang.Exception -> L27
                if (r13 != r1) goto L55
                goto L91
            L55:
                com.rajat.pdfviewer.PdfRendererCore r13 = (com.rajat.pdfviewer.PdfRendererCore) r13     // Catch: java.lang.Exception -> L27
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L27
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView$initWithFile$1$1 r5 = new com.rajat.pdfviewer.PdfRendererView$initWithFile$1$1     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView r6 = r12.this$0     // Catch: java.lang.Exception -> L27
                java.io.File r7 = r12.$file     // Catch: java.lang.Exception -> L27
                r5.<init>(r6, r13, r7, r2)     // Catch: java.lang.Exception -> L27
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5     // Catch: java.lang.Exception -> L27
                r13 = r12
                kotlin.coroutines.Continuation r13 = (kotlin.coroutines.Continuation) r13     // Catch: java.lang.Exception -> L27
                r12.label = r4     // Catch: java.lang.Exception -> L27
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r0, r5, r13)     // Catch: java.lang.Exception -> L27
                if (r13 != r1) goto L74
                goto L91
            L74:
                kotlin.Unit r13 = (kotlin.Unit) r13     // Catch: java.lang.Exception -> L27
                goto L94
            L77:
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0
                com.rajat.pdfviewer.PdfRendererView$initWithFile$1$2 r4 = new com.rajat.pdfviewer.PdfRendererView$initWithFile$1$2
                com.rajat.pdfviewer.PdfRendererView r5 = r12.this$0
                r4.<init>(r5, r13, r2)
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
                r13 = r12
                kotlin.coroutines.Continuation r13 = (kotlin.coroutines.Continuation) r13
                r12.label = r3
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r0, r4, r13)
                if (r13 != r1) goto L92
            L91:
                return r1
            L92:
                kotlin.Unit r13 = (kotlin.Unit) r13
            L94:
                kotlin.Unit r13 = kotlin.Unit.INSTANCE
                return r13
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererView.C07411.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$initWithFile$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PdfRendererView.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$initWithFile$1$1", f = "PdfRendererView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C01841 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ File $file;
            final /* synthetic */ PdfRendererCore $renderer;
            int label;
            final /* synthetic */ PdfRendererView this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01841(PdfRendererView pdfRendererView, PdfRendererCore pdfRendererCore, File file, Continuation<? super C01841> continuation) {
                super(2, continuation);
                this.this$0 = pdfRendererView;
                this.$renderer = pdfRendererCore;
                this.$file = file;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01841(this.this$0, this.$renderer, this.$file, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01841) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.initializeRenderer(this.$renderer);
                    StatusCallBack statusListener = this.this$0.getStatusListener();
                    if (statusListener == null) {
                        return null;
                    }
                    String absolutePath = this.$file.getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                    statusListener.onPdfLoadSuccess(absolutePath);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$initWithFile$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PdfRendererView.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$initWithFile$1$2", f = "PdfRendererView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ PdfRendererView this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(PdfRendererView pdfRendererView, Exception exc, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = pdfRendererView;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                StatusCallBack statusListener = this.this$0.getStatusListener();
                if (statusListener == null) {
                    return null;
                }
                statusListener.onError(this.$e);
                return Unit.INSTANCE;
            }
        }
    }

    public final void initWithUri(Uri uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        String strValueOf = String.valueOf(uri.toString().hashCode());
        StatusCallBack statusCallBack = this.statusListener;
        if (statusCallBack != null) {
            statusCallBack.onPdfRenderStart();
        }
        BuildersKt__Builders_commonKt.launch$default(this.viewScope, null, null, new C07421(uri, strValueOf, null), 3, null);
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$initWithUri$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererView.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$initWithUri$1", f = "PdfRendererView.kt", i = {}, l = {188, 189, 194}, m = "invokeSuspend", n = {}, s = {})
    static final class C07421 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $cacheIdentifier;
        final /* synthetic */ Uri $uri;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07421(Uri uri, String str, Continuation<? super C07421> continuation) {
            super(2, continuation);
            this.$uri = uri;
            this.$cacheIdentifier = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfRendererView.this.new C07421(this.$uri, this.$cacheIdentifier, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07421) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:29:0x009f, code lost:
        
            if (r14 == r1) goto L30;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                r13 = this;
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r0 = r13.label
                r2 = 0
                r3 = 3
                r4 = 2
                r5 = 1
                if (r0 == 0) goto L2a
                if (r0 == r5) goto L23
                if (r0 == r4) goto L1f
                if (r0 != r3) goto L17
                kotlin.ResultKt.throwOnFailure(r14)
                goto La2
            L17:
                java.lang.IllegalStateException r14 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r14.<init>(r0)
                throw r14
            L1f:
                kotlin.ResultKt.throwOnFailure(r14)     // Catch: java.lang.Exception -> L27
                goto L84
            L23:
                kotlin.ResultKt.throwOnFailure(r14)     // Catch: java.lang.Exception -> L27
                goto L65
            L27:
                r0 = move-exception
                r14 = r0
                goto L87
            L2a:
                kotlin.ResultKt.throwOnFailure(r14)
                com.rajat.pdfviewer.PdfRendererView r14 = com.rajat.pdfviewer.PdfRendererView.this     // Catch: java.lang.Exception -> L27
                android.content.Context r14 = r14.getContext()     // Catch: java.lang.Exception -> L27
                android.content.ContentResolver r14 = r14.getContentResolver()     // Catch: java.lang.Exception -> L27
                android.net.Uri r0 = r13.$uri     // Catch: java.lang.Exception -> L27
                java.lang.String r6 = "r"
                android.os.ParcelFileDescriptor r9 = r14.openFileDescriptor(r0, r6)     // Catch: java.lang.Exception -> L27
                if (r9 != 0) goto L44
                kotlin.Unit r14 = kotlin.Unit.INSTANCE     // Catch: java.lang.Exception -> L27
                return r14
            L44:
                com.rajat.pdfviewer.PdfRendererCore$Companion r7 = com.rajat.pdfviewer.PdfRendererCore.INSTANCE     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView r14 = com.rajat.pdfviewer.PdfRendererView.this     // Catch: java.lang.Exception -> L27
                android.content.Context r8 = r14.getContext()     // Catch: java.lang.Exception -> L27
                java.lang.String r14 = "getContext(...)"
                kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r8, r14)     // Catch: java.lang.Exception -> L27
                java.lang.String r10 = r13.$cacheIdentifier     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView r14 = com.rajat.pdfviewer.PdfRendererView.this     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.util.CacheStrategy r11 = com.rajat.pdfviewer.PdfRendererView.access$getCacheStrategy$p(r14)     // Catch: java.lang.Exception -> L27
                r12 = r13
                kotlin.coroutines.Continuation r12 = (kotlin.coroutines.Continuation) r12     // Catch: java.lang.Exception -> L27
                r13.label = r5     // Catch: java.lang.Exception -> L27
                java.lang.Object r14 = r7.create(r8, r9, r10, r11, r12)     // Catch: java.lang.Exception -> L27
                if (r14 != r1) goto L65
                goto La1
            L65:
                com.rajat.pdfviewer.PdfRendererCore r14 = (com.rajat.pdfviewer.PdfRendererCore) r14     // Catch: java.lang.Exception -> L27
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()     // Catch: java.lang.Exception -> L27
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView$initWithUri$1$1 r5 = new com.rajat.pdfviewer.PdfRendererView$initWithUri$1$1     // Catch: java.lang.Exception -> L27
                com.rajat.pdfviewer.PdfRendererView r6 = com.rajat.pdfviewer.PdfRendererView.this     // Catch: java.lang.Exception -> L27
                android.net.Uri r7 = r13.$uri     // Catch: java.lang.Exception -> L27
                r5.<init>(r6, r14, r7, r2)     // Catch: java.lang.Exception -> L27
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5     // Catch: java.lang.Exception -> L27
                r14 = r13
                kotlin.coroutines.Continuation r14 = (kotlin.coroutines.Continuation) r14     // Catch: java.lang.Exception -> L27
                r13.label = r4     // Catch: java.lang.Exception -> L27
                java.lang.Object r14 = kotlinx.coroutines.BuildersKt.withContext(r0, r5, r14)     // Catch: java.lang.Exception -> L27
                if (r14 != r1) goto L84
                goto La1
            L84:
                kotlin.Unit r14 = (kotlin.Unit) r14     // Catch: java.lang.Exception -> L27
                goto La4
            L87:
                kotlinx.coroutines.MainCoroutineDispatcher r0 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r0 = (kotlin.coroutines.CoroutineContext) r0
                com.rajat.pdfviewer.PdfRendererView$initWithUri$1$2 r4 = new com.rajat.pdfviewer.PdfRendererView$initWithUri$1$2
                com.rajat.pdfviewer.PdfRendererView r5 = com.rajat.pdfviewer.PdfRendererView.this
                r4.<init>(r5, r14, r2)
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
                r14 = r13
                kotlin.coroutines.Continuation r14 = (kotlin.coroutines.Continuation) r14
                r13.label = r3
                java.lang.Object r14 = kotlinx.coroutines.BuildersKt.withContext(r0, r4, r14)
                if (r14 != r1) goto La2
            La1:
                return r1
            La2:
                kotlin.Unit r14 = (kotlin.Unit) r14
            La4:
                kotlin.Unit r14 = kotlin.Unit.INSTANCE
                return r14
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererView.C07421.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$initWithUri$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PdfRendererView.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$initWithUri$1$1", f = "PdfRendererView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C01851 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ PdfRendererCore $renderer;
            final /* synthetic */ Uri $uri;
            int label;
            final /* synthetic */ PdfRendererView this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01851(PdfRendererView pdfRendererView, PdfRendererCore pdfRendererCore, Uri uri, Continuation<? super C01851> continuation) {
                super(2, continuation);
                this.this$0 = pdfRendererView;
                this.$renderer = pdfRendererCore;
                this.$uri = uri;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01851(this.this$0, this.$renderer, this.$uri, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01851) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.this$0.initializeRenderer(this.$renderer);
                    StatusCallBack statusListener = this.this$0.getStatusListener();
                    if (statusListener == null) {
                        return null;
                    }
                    statusListener.onPdfLoadSuccess("uri:" + this.$uri);
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$initWithUri$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PdfRendererView.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$initWithUri$1$2", f = "PdfRendererView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ PdfRendererView this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(PdfRendererView pdfRendererView, Exception exc, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = pdfRendererView;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                StatusCallBack statusListener = this.this$0.getStatusListener();
                if (statusListener == null) {
                    return null;
                }
                statusListener.onError(this.$e);
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void initializeRenderer(PdfRendererCore renderer) {
        if (this.pdfRendererCoreInitialised) {
            Job.DefaultImpls.cancel$default((Job) this.viewJob, (CancellationException) null, 1, (Object) null);
            removeAllViews();
            if (this.recyclerView != null) {
                getRecyclerView().setAdapter(null);
            }
        }
        PdfRendererCore.INSTANCE.setEnableDebugMetrics(true);
        this.pdfRendererCore = renderer;
        this.pdfRendererCoreInitialised = true;
        addView(LayoutInflater.from(getContext()).inflate(R.layout.pdf_rendererview, (ViewGroup) this, false));
        setRecyclerView((PinchZoomRecyclerView) findViewById(R.id.recyclerView));
        this.pageNo = (TextView) findViewById(R.id.pageNumber);
        Context context = getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        PdfRendererCore pdfRendererCore = this.pdfRendererCore;
        if (pdfRendererCore == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdfRendererCore");
            pdfRendererCore = null;
        }
        this.pdfViewAdapter = new PdfViewAdapter(context, pdfRendererCore, this, this.pageMargin, this.enableLoadingForPages);
        PinchZoomRecyclerView recyclerView = getRecyclerView();
        PdfViewAdapter pdfViewAdapter = this.pdfViewAdapter;
        if (pdfViewAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdfViewAdapter");
            pdfViewAdapter = null;
        }
        recyclerView.setAdapter(pdfViewAdapter);
        recyclerView.setItemAnimator(new DefaultItemAnimator());
        if (this.showDivider) {
            DividerItemDecoration dividerItemDecoration = new DividerItemDecoration(recyclerView.getContext(), 1);
            Drawable drawable = this.divider;
            if (drawable != null) {
                dividerItemDecoration.setDrawable(drawable);
            }
            recyclerView.addItemDecoration(dividerItemDecoration);
        }
        recyclerView.setZoomEnabled(this.isZoomEnabled);
        PinchZoomRecyclerView recyclerView2 = getRecyclerView();
        TextView textView = this.pageNo;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pageNo");
            textView = null;
        }
        recyclerView2.addOnScrollListener(new PdfPageScrollListener(textView, new Function0() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Integer.valueOf(this.f$0.getTotalPageCount());
            }
        }, new Function1() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PdfRendererView.initializeRenderer$lambda$9(this.f$0, ((Integer) obj).intValue());
            }
        }, new Function1() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda12
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return PdfRendererView.initializeRenderer$lambda$10(this.f$0, ((Integer) obj).intValue());
            }
        }));
        getRecyclerView().postDelayed(new Runnable() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                PdfRendererView.initializeRenderer$lambda$11(this.f$0);
            }
        }, 500L);
        getRecyclerView().setOnZoomChangeListener(new Function2() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return PdfRendererView.initializeRenderer$lambda$12(this.f$0, ((Boolean) obj).booleanValue(), ((Float) obj2).floatValue());
            }
        });
        getRecyclerView().post(new Runnable() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                PdfRendererView.initializeRenderer$lambda$13(this.f$0);
            }
        });
        Integer num = this.pendingJumpPage;
        if (num != null) {
            jumpToPage$default(this, num.intValue(), false, 0L, 6, null);
            this.pendingJumpPage = null;
        }
        preloadCacheIntoMemory();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initializeRenderer$lambda$9(PdfRendererView pdfRendererView, int i) {
        pdfRendererView.updatePageNumberDisplay(i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initializeRenderer$lambda$10(PdfRendererView pdfRendererView, int i) {
        PdfRendererCore pdfRendererCore = pdfRendererView.pdfRendererCore;
        if (pdfRendererCore == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdfRendererCore");
            pdfRendererCore = null;
        }
        pdfRendererCore.schedulePrefetch(i, pdfRendererView.getRecyclerView().getWidth(), pdfRendererView.getRecyclerView().getHeight(), 0);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeRenderer$lambda$11(PdfRendererView pdfRendererView) {
        if (pdfRendererView.restoredScrollPosition != -1) {
            pdfRendererView.getRecyclerView().scrollToPosition(pdfRendererView.restoredScrollPosition);
            pdfRendererView.restoredScrollPosition = -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit initializeRenderer$lambda$12(PdfRendererView pdfRendererView, boolean z, float f) {
        ZoomListener zoomListener = pdfRendererView.zoomListener;
        if (zoomListener != null) {
            zoomListener.onZoomChanged(z, f);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initializeRenderer$lambda$13(PdfRendererView pdfRendererView) {
        Function0<Unit> function0 = pdfRendererView.postInitializationAction;
        if (function0 != null) {
            function0.invoke();
        }
        StatusCallBack statusCallBack = pdfRendererView.statusListener;
        if (statusCallBack != null) {
            statusCallBack.onPdfRenderSuccess();
        }
        pdfRendererView.postInitializationAction = null;
    }

    public static /* synthetic */ void jumpToPage$default(PdfRendererView pdfRendererView, int i, boolean z, long j, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = true;
        }
        if ((i2 & 4) != 0) {
            j = 150;
        }
        pdfRendererView.jumpToPage(i, z, j);
    }

    public final void jumpToPage(final int pageNumber, final boolean smoothScroll, long delayMillis) {
        if (pageNumber < 0 || pageNumber >= getTotalPageCount()) {
            return;
        }
        if (this.recyclerView == null) {
            this.pendingJumpPage = Integer.valueOf(pageNumber);
        } else {
            getRecyclerView().postDelayed(new Runnable() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    PdfRendererView.jumpToPage$lambda$16(this.f$0, smoothScroll, pageNumber);
                }
            }, delayMillis);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void jumpToPage$lambda$16(final PdfRendererView pdfRendererView, boolean z, int i) {
        RecyclerView.Adapter adapter;
        RecyclerView.LayoutManager layoutManager = pdfRendererView.getRecyclerView().getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager == null || (adapter = pdfRendererView.getRecyclerView().getAdapter()) == null || adapter.getItemCount() == 0) {
            return;
        }
        if (z) {
            linearLayoutManager.smoothScrollToPosition(pdfRendererView.getRecyclerView(), new RecyclerView.State(), i);
        } else {
            linearLayoutManager.scrollToPositionWithOffset(i, 0);
        }
        pdfRendererView.getRecyclerView().post(new Runnable() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.forceUpdatePageNumber();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0032 A[PHI: r0
  0x0032: PHI (r0v10 java.lang.Integer) = (r0v5 java.lang.Integer), (r0v7 java.lang.Integer) binds: [B:6:0x0030, B:12:0x0046] A[DONT_GENERATE, DONT_INLINE]] */
    public final void forceUpdatePageNumber() {
        RecyclerView.LayoutManager layoutManager = getRecyclerView().getLayoutManager();
        Intrinsics.checkNotNull(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager");
        LinearLayoutManager linearLayoutManager = (LinearLayoutManager) layoutManager;
        int iFindFirstVisibleItemPosition = linearLayoutManager.findFirstVisibleItemPosition();
        int iFindFirstCompletelyVisibleItemPosition = linearLayoutManager.findFirstCompletelyVisibleItemPosition();
        int iFindLastVisibleItemPosition = linearLayoutManager.findLastVisibleItemPosition();
        Integer numValueOf = Integer.valueOf(linearLayoutManager.findLastCompletelyVisibleItemPosition());
        if (numValueOf.intValue() == -1) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            iFindFirstVisibleItemPosition = numValueOf.intValue();
        } else {
            numValueOf = Integer.valueOf(iFindLastVisibleItemPosition);
            if (numValueOf.intValue() == -1) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iFindFirstVisibleItemPosition = numValueOf.intValue();
            } else {
                Integer numValueOf2 = Integer.valueOf(iFindFirstCompletelyVisibleItemPosition);
                Integer num = numValueOf2.intValue() != -1 ? numValueOf2 : null;
                if (num != null) {
                    iFindFirstVisibleItemPosition = num.intValue();
                }
            }
        }
        this.positionToUseForState = iFindFirstVisibleItemPosition;
        updatePageNumberDisplay(iFindFirstVisibleItemPosition);
    }

    private final void updatePageNumberDisplay(int position) {
        if (position != -1) {
            TextView textView = this.pageNo;
            TextView textView2 = null;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pageNo");
                textView = null;
            }
            int i = position + 1;
            textView.setText(getContext().getString(R.string.pdfView_page_no, Integer.valueOf(i), Integer.valueOf(getTotalPageCount())));
            TextView textView3 = this.pageNo;
            if (textView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pageNo");
                textView3 = null;
            }
            textView3.setVisibility(0);
            if (position == 0) {
                TextView textView4 = this.pageNo;
                if (textView4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pageNo");
                } else {
                    textView2 = textView4;
                }
                textView2.postDelayed(new Runnable() { // from class: com.rajat.pdfviewer.PdfRendererView$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        PdfRendererView.updatePageNumberDisplay$lambda$20(this.f$0);
                    }
                }, TimedUndoAdapter.DEFAULT_TIMEOUT_MS);
            }
            StatusCallBack statusCallBack = this.statusListener;
            if (statusCallBack != null) {
                statusCallBack.onPageChanged(i, getTotalPageCount());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updatePageNumberDisplay$lambda$20(PdfRendererView pdfRendererView) {
        TextView textView = pdfRendererView.pageNo;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pageNo");
            textView = null;
        }
        textView.setVisibility(8);
    }

    private final void getAttrs(AttributeSet attrs, int defStyle) {
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attrs, R.styleable.PdfRendererView, defStyle, 0);
        Intrinsics.checkNotNullExpressionValue(typedArrayObtainStyledAttributes, "obtainStyledAttributes(...)");
        setTypeArray(typedArrayObtainStyledAttributes);
    }

    private final void setTypeArray(TypedArray typedArray) {
        this.showDivider = typedArray.getBoolean(R.styleable.PdfRendererView_pdfView_showDivider, true);
        this.divider = typedArray.getDrawable(R.styleable.PdfRendererView_pdfView_divider);
        this.enableLoadingForPages = typedArray.getBoolean(R.styleable.PdfRendererView_pdfView_enableLoadingForPages, false);
        this.disableScreenshots = typedArray.getBoolean(R.styleable.PdfRendererView_pdfView_disableScreenshots, false);
        this.isZoomEnabled = typedArray.getBoolean(R.styleable.PdfRendererView_pdfView_enableZoom, true);
        int dimensionPixelSize = typedArray.getDimensionPixelSize(R.styleable.PdfRendererView_pdfView_page_margin, 0);
        this.pageMargin.set(typedArray.getDimensionPixelSize(R.styleable.PdfRendererView_pdfView_page_marginLeft, dimensionPixelSize), typedArray.getDimensionPixelSize(R.styleable.PdfRendererView_pdfView_page_marginTop, dimensionPixelSize), typedArray.getDimensionPixelSize(R.styleable.PdfRendererView_pdfView_page_marginRight, dimensionPixelSize), typedArray.getDimensionPixelSize(R.styleable.PdfRendererView_pdfView_page_marginBottom, dimensionPixelSize));
        applyScreenshotSecurity();
        typedArray.recycle();
    }

    private final void applyScreenshotSecurity() {
        Window window;
        if (this.disableScreenshots) {
            Context context = getContext();
            Activity activity = context instanceof Activity ? (Activity) context : null;
            if (activity == null || (window = activity.getWindow()) == null) {
                return;
            }
            window.addFlags(8192);
        }
    }

    public final void closePdfRender() {
        if (this.pdfRendererCoreInitialised) {
            PdfRendererCore pdfRendererCore = this.pdfRendererCore;
            if (pdfRendererCore == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pdfRendererCore");
                pdfRendererCore = null;
            }
            pdfRendererCore.closePdfRender();
            this.pdfRendererCoreInitialised = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object getBitmapByPage(int i, Continuation<? super Bitmap> continuation) {
        PdfRendererCore pdfRendererCore = this.pdfRendererCore;
        if (pdfRendererCore == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdfRendererCore");
            pdfRendererCore = null;
        }
        return pdfRendererCore.getBitmapFromCache(i, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x005b  */
    /* JADX WARN: Code duplicated, block: B:19:0x006e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:22:0x0073  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x006c -> B:20:0x006f). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object getLoadedBitmaps(kotlin.coroutines.Continuation<? super java.util.List<android.graphics.Bitmap>> r6) {
        /*
            r5 = this;
            boolean r0 = r6 instanceof com.rajat.pdfviewer.PdfRendererView.AnonymousClass1
            if (r0 == 0) goto L14
            r0 = r6
            com.rajat.pdfviewer.PdfRendererView$getLoadedBitmaps$1 r0 = (com.rajat.pdfviewer.PdfRendererView.AnonymousClass1) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r1 = r1 & r2
            if (r1 == 0) goto L14
            int r6 = r0.label
            int r6 = r6 - r2
            r0.label = r6
            goto L19
        L14:
            com.rajat.pdfviewer.PdfRendererView$getLoadedBitmaps$1 r0 = new com.rajat.pdfviewer.PdfRendererView$getLoadedBitmaps$1
            r0.<init>(r6)
        L19:
            java.lang.Object r6 = r0.result
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 1
            if (r2 == 0) goto L3a
            if (r2 != r3) goto L32
            java.lang.Object r2 = r0.L$1
            java.util.Iterator r2 = (java.util.Iterator) r2
            java.lang.Object r4 = r0.L$0
            java.util.Collection r4 = (java.util.Collection) r4
            kotlin.ResultKt.throwOnFailure(r6)
            goto L6f
        L32:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r0)
            throw r6
        L3a:
            kotlin.ResultKt.throwOnFailure(r6)
            r6 = 0
            int r2 = r5.getTotalPageCount()
            kotlin.ranges.IntRange r6 = kotlin.ranges.RangesKt.until(r6, r2)
            java.lang.Iterable r6 = (java.lang.Iterable) r6
            java.util.ArrayList r2 = new java.util.ArrayList
            r2.<init>()
            java.util.Collection r2 = (java.util.Collection) r2
            java.util.Iterator r6 = r6.iterator()
            r4 = r2
            r2 = r6
        L55:
            boolean r6 = r2.hasNext()
            if (r6 == 0) goto L77
            r6 = r2
            kotlin.collections.IntIterator r6 = (kotlin.collections.IntIterator) r6
            int r6 = r6.nextInt()
            r0.L$0 = r4
            r0.L$1 = r2
            r0.label = r3
            java.lang.Object r6 = r5.getBitmapByPage(r6, r0)
            if (r6 != r1) goto L6f
            return r1
        L6f:
            android.graphics.Bitmap r6 = (android.graphics.Bitmap) r6
            if (r6 == 0) goto L55
            r4.add(r6)
            goto L55
        L77:
            java.util.List r4 = (java.util.List) r4
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfRendererView.getLoadedBitmaps(kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void setZoomEnabled(boolean zoomEnabled) {
        this.isZoomEnabled = zoomEnabled;
    }

    /* JADX INFO: renamed from: getZoomEnabled, reason: from getter */
    public final boolean getIsZoomEnabled() {
        return this.isZoomEnabled;
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfRendererView$preloadCacheIntoMemory$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfRendererView.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfRendererView$preloadCacheIntoMemory$1", f = "PdfRendererView.kt", i = {0}, l = {427}, m = "invokeSuspend", n = {"renderer"}, s = {"L$0"})
    static final class C07431 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        int label;

        C07431(Continuation<? super C07431> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfRendererView.this.new C07431(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07431) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Iterator<Integer> it2;
            PdfRendererCore pdfRendererCore;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                PdfRendererCore pdfRendererCore2 = PdfRendererView.this.pdfRendererCore;
                if (pdfRendererCore2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pdfRendererCore");
                    pdfRendererCore2 = null;
                }
                it2 = RangesKt.until(0, pdfRendererCore2.getPageCount()).iterator();
                pdfRendererCore = pdfRendererCore2;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it2 = (Iterator) this.L$1;
                pdfRendererCore = (PdfRendererCore) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            while (it2.hasNext()) {
                int iNextInt = ((IntIterator) it2).nextInt();
                this.L$0 = pdfRendererCore;
                this.L$1 = it2;
                this.label = 1;
                if (pdfRendererCore.getBitmapFromCache(iNextInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void preloadCacheIntoMemory() {
        BuildersKt__Builders_commonKt.launch$default(this.viewScope, null, null, new C07431(null), 3, null);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.recyclerView != null) {
            getRecyclerView().setAdapter(null);
        }
        closePdfRender();
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        Bundle bundle = new Bundle();
        bundle.putParcelable("superState", parcelableOnSaveInstanceState);
        if (this.recyclerView != null) {
            bundle.putInt("scrollPosition", this.positionToUseForState);
        }
        return bundle;
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable state) {
        Parcelable parcelable;
        if (state instanceof Bundle) {
            if (Build.VERSION.SDK_INT >= 33) {
                parcelable = (Parcelable) ((Bundle) state).getParcelable("superState", Parcelable.class);
            } else {
                parcelable = ((Bundle) state).getParcelable("superState");
            }
            super.onRestoreInstanceState(parcelable);
            this.restoredScrollPosition = ((Bundle) state).getInt("scrollPosition", this.positionToUseForState);
            return;
        }
        super.onRestoreInstanceState(state);
    }

    public final int getScrollDirection() {
        int i = this.lastDy;
        if (i > 0) {
            return 1;
        }
        return i < 0 ? -1 : 0;
    }
}
