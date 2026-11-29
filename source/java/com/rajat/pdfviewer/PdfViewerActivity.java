package com.rajat.pdfviewer;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.text.TextUtils;
import android.util.Log;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.Window;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.ComponentActivity;
import androidx.activity.EdgeToEdge;
import androidx.activity.SystemBarStyle;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.viewmodel.CreationExtras;
import com.google.android.material.appbar.MaterialToolbar;
import com.rajat.pdfviewer.databinding.ActivityPdfViewerBinding;
import com.rajat.pdfviewer.util.CacheStrategy;
import com.rajat.pdfviewer.util.EdgeToEdgeHelper;
import com.rajat.pdfviewer.util.NetworkUtil;
import com.rajat.pdfviewer.util.ThemeValidator;
import com.rajat.pdfviewer.util.ToolbarStyle;
import com.rajat.pdfviewer.util.ToolbarTitleBehavior;
import com.rajat.pdfviewer.util.ViewerStrings;
import com.rajat.pdfviewer.util.ViewerStyle;
import com.rajat.pdfviewer.util.saveTo;
import it.feio.android.simplegallery.GalleryPagerFragment;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.Map;
import kotlin.Lazy;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.enums.EnumEntries;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.IntCompanionObject;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: PdfViewerActivity.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0003\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0007\u0018\u0000 S2\u00020\u0001:\u0001SB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010&\u001a\u00020'2\b\u0010(\u001a\u0004\u0018\u00010)H\u0014J\b\u0010*\u001a\u00020'H\u0002J\u0010\u0010+\u001a\u00020'2\u0006\u0010,\u001a\u00020-H\u0002J\b\u0010.\u001a\u00020'H\u0002J\b\u0010/\u001a\u00020'H\u0002J\b\u00100\u001a\u00020'H\u0002J\u0010\u00101\u001a\u00020#2\u0006\u00102\u001a\u000203H\u0002J\u0018\u00104\u001a\u00020'2\u0006\u00105\u001a\u00020\u00052\u0006\u00106\u001a\u00020#H\u0002J\u0010\u00107\u001a\u00020#2\u0006\u00108\u001a\u000209H\u0016J\b\u0010:\u001a\u00020#H\u0007J\u0010\u0010;\u001a\u00020#2\u0006\u0010<\u001a\u00020\u0011H\u0016J\u0012\u0010=\u001a\u00020'2\b\u0010\u0012\u001a\u0004\u0018\u00010\u0005H\u0002J\u0012\u0010>\u001a\u00020'2\b\u0010\u0012\u001a\u0004\u0018\u00010\u0005H\u0002J\u0018\u0010?\u001a\u00020'2\b\u0010@\u001a\u0004\u0018\u00010\u0005H\u0082@¢\u0006\u0002\u0010AJ\u0010\u0010B\u001a\u00020'2\u0006\u0010C\u001a\u00020\u0005H\u0002J\f\u0010D\u001a\u00020'*\u00020#H\u0002J\b\u0010G\u001a\u00020'H\u0002J\b\u0010H\u001a\u00020'H\u0002J\u0006\u0010I\u001a\u00020'J\u0010\u0010J\u001a\u00020'2\u0006\u0010K\u001a\u00020\u0005H\u0002J\u0018\u0010N\u001a\u00020'2\u0006\u0010@\u001a\u00020\u00052\u0006\u0010K\u001a\u00020\u0005H\u0002J\u0018\u0010O\u001a\u00020'2\u0006\u0010@\u001a\u00020\u00052\u0006\u0010K\u001a\u00020\u0005H\u0002J\b\u0010P\u001a\u00020'H\u0014J\u0010\u0010Q\u001a\u00020'2\u0006\u0010R\u001a\u00020#H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\u0017\u001a\u00020\u00188BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\u001c\u001a\u0004\b\u0019\u0010\u001aR\u001c\u0010\u001d\u001a\u0004\u0018\u00010\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u001f\"\u0004\b \u0010!R\u000e\u0010\"\u001a\u00020#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082.¢\u0006\u0002\n\u0000R\u0014\u0010E\u001a\b\u0012\u0004\u0012\u00020\u00050FX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010L\u001a\b\u0012\u0004\u0012\u00020M0FX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006T"}, d2 = {"Lcom/rajat/pdfviewer/PdfViewerActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "<init>", "()V", "file_not_downloaded_yet", "", "file_saved_to_downloads", "file_saved_successfully", "error_no_internet_connection", "permission_required", "permission_required_title", "error_pdf_corrupted", "pdf_viewer_retry", "pdf_viewer_grant", "pdf_viewer_cancel", "pdf_viewer_error", "menuItem", "Landroid/view/MenuItem;", "fileUrl", "headers", "Lcom/rajat/pdfviewer/HeaderData;", "binding", "Lcom/rajat/pdfviewer/databinding/ActivityPdfViewerBinding;", "viewModel", "Lcom/rajat/pdfviewer/PdfViewerViewModel;", "getViewModel", "()Lcom/rajat/pdfviewer/PdfViewerViewModel;", "viewModel$delegate", "Lkotlin/Lazy;", "downloadedFilePath", "getDownloadedFilePath", "()Ljava/lang/String;", "setDownloadedFilePath", "(Ljava/lang/String;)V", "isDownloadButtonEnabled", "", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "configureToolbar", "applyEdgeToEdge", "window", "Landroid/view/Window;", "applyThemeAttributes", "extractIntentExtras", "init", "isRetryable", "error", "", "showErrorDialog", "message", "shouldRetry", "onCreateOptionsMenu", "menu", "Landroid/view/Menu;", "isDownloadButtonVisible", "onOptionsItemSelected", "item", "loadFileFromNetwork", "initPdfViewer", "initPdfViewerWithPath", "filePath", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "onPdfError", "e", "showProgressBar", "requestPermissionLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "requestStoragePermission", "checkAndStartDownload", "startDownload", "promptUserForLocation", "fileName", "createFileLauncher", "Landroid/content/Intent;", "saveFileToPublicDirectoryScopedStorage", "saveFileToPublicDirectoryLegacy", "onDestroy", "updateDownloadButtonState", "isEnabled", "Companion", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class PdfViewerActivity extends AppCompatActivity {
    public static final String CACHE_STRATEGY = "cache_strategy";
    public static final String ENABLE_FILE_DOWNLOAD = "enable_download";
    public static final String ENABLE_ZOOM = "enable_zoom";
    public static final String FILE_TITLE = "pdf_file_title";
    public static final String FILE_URL = "pdf_file_url";
    public static final String FROM_ASSETS = "from_assests";
    public static final String TITLE_BEHAVIOR = "title_behavior";
    private static boolean enableDownload;
    private static boolean isFromAssets;
    private static boolean isPDFFromPath;
    private ActivityPdfViewerBinding binding;
    private CacheStrategy cacheStrategy;
    private String downloadedFilePath;
    private String error_no_internet_connection;
    private String error_pdf_corrupted;
    private String fileUrl;
    private String file_not_downloaded_yet;
    private String file_saved_successfully;
    private String file_saved_to_downloads;
    private HeaderData headers;
    private boolean isDownloadButtonEnabled;
    private MenuItem menuItem;
    private String pdf_viewer_cancel;
    private String pdf_viewer_error;
    private String pdf_viewer_grant;
    private String pdf_viewer_retry;
    private String permission_required;
    private String permission_required_title;

    /* JADX INFO: renamed from: viewModel$delegate, reason: from kotlin metadata */
    private final Lazy viewModel;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static boolean SAVE_TO_DOWNLOADS = true;
    private static boolean isZoomEnabled = true;
    private final ActivityResultLauncher<String> requestPermissionLauncher = registerForActivityResult((ActivityResultContract) new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.rajat.pdfviewer.PdfViewerActivity$$ExternalSyntheticLambda5
        public final void onActivityResult(Object obj) {
            PdfViewerActivity.requestPermissionLauncher$lambda$8(this.f$0, ((Boolean) obj).booleanValue());
        }
    });
    private final ActivityResultLauncher<Intent> createFileLauncher = registerForActivityResult((ActivityResultContract) new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.rajat.pdfviewer.PdfViewerActivity$$ExternalSyntheticLambda6
        public final void onActivityResult(Object obj) {
            PdfViewerActivity.createFileLauncher$lambda$12(this.f$0, (ActivityResult) obj);
        }
    });

    /* JADX INFO: compiled from: PdfViewerActivity.kt */
    @Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003Jl\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010\u00052\b\u0010 \u001a\u0004\u0018\u00010\u00052\u0006\u0010!\u001a\u00020\"2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010#\u001a\u00020\f2\u0014\b\u0002\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\n\b\u0002\u0010&\u001a\u0004\u0018\u00010'2\b\b\u0002\u0010(\u001a\u00020)JV\u0010*\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\b\u0010+\u001a\u0004\u0018\u00010\u00052\b\u0010 \u001a\u0004\u0018\u00010\u00052\u0006\u0010!\u001a\u00020\"2\b\b\u0002\u0010,\u001a\u00020\f2\b\b\u0002\u0010#\u001a\u00020\f2\n\b\u0002\u0010&\u001a\u0004\u0018\u00010'2\b\b\u0002\u0010(\u001a\u00020)R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u000e\"\u0004\b\u0012\u0010\u0010R\u001a\u0010\u0013\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u000e\"\u0004\b\u0014\u0010\u0010R\u001a\u0010\u0015\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u000e\"\u0004\b\u0017\u0010\u0010R\u001a\u0010\u0018\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u000e\"\u0004\b\u0019\u0010\u0010R\u000e\u0010\u001a\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006-"}, d2 = {"Lcom/rajat/pdfviewer/PdfViewerActivity$Companion;", "", "<init>", "()V", "FILE_URL", "", "FILE_TITLE", "ENABLE_FILE_DOWNLOAD", "FROM_ASSETS", "TITLE_BEHAVIOR", "ENABLE_ZOOM", "enableDownload", "", "getEnableDownload", "()Z", "setEnableDownload", "(Z)V", "isPDFFromPath", "setPDFFromPath", "isFromAssets", "setFromAssets", "SAVE_TO_DOWNLOADS", "getSAVE_TO_DOWNLOADS", "setSAVE_TO_DOWNLOADS", "isZoomEnabled", "setZoomEnabled", "CACHE_STRATEGY", "launchPdfFromUrl", "Landroid/content/Intent;", "context", "Landroid/content/Context;", "pdfUrl", "pdfTitle", "saveTo", "Lcom/rajat/pdfviewer/util/saveTo;", "enableZoom", "headers", "", "toolbarTitleBehavior", "Lcom/rajat/pdfviewer/util/ToolbarTitleBehavior;", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "launchPdfFromPath", GalleryPagerFragment.ARG_PATH, "fromAssets", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ Intent launchPdfFromUrl$default(Companion companion, Context context, String str, String str2, saveTo saveto, boolean z, boolean z2, Map map, ToolbarTitleBehavior toolbarTitleBehavior, CacheStrategy cacheStrategy, int i, Object obj) {
            if ((i & 16) != 0) {
                z = true;
            }
            if ((i & 32) != 0) {
                z2 = true;
            }
            if ((i & 64) != 0) {
                map = MapsKt.emptyMap();
            }
            if ((i & 128) != 0) {
                toolbarTitleBehavior = null;
            }
            if ((i & 256) != 0) {
                cacheStrategy = CacheStrategy.MAXIMIZE_PERFORMANCE;
            }
            return companion.launchPdfFromUrl(context, str, str2, saveto, z, z2, map, toolbarTitleBehavior, cacheStrategy);
        }

        public final boolean getEnableDownload() {
            return PdfViewerActivity.enableDownload;
        }

        public final boolean getSAVE_TO_DOWNLOADS() {
            return PdfViewerActivity.SAVE_TO_DOWNLOADS;
        }

        public final boolean isFromAssets() {
            return PdfViewerActivity.isFromAssets;
        }

        public final boolean isPDFFromPath() {
            return PdfViewerActivity.isPDFFromPath;
        }

        public final boolean isZoomEnabled() {
            return PdfViewerActivity.isZoomEnabled;
        }

        public final Intent launchPdfFromPath(Context context, String path, String pdfTitle, saveTo saveTo, boolean fromAssets, boolean enableZoom, ToolbarTitleBehavior toolbarTitleBehavior, CacheStrategy cacheStrategy) {
            Intrinsics.checkNotNullParameter(saveTo, "saveTo");
            Intrinsics.checkNotNullParameter(cacheStrategy, "cacheStrategy");
            Intent intent = new Intent(context, (Class<?>) PdfViewerActivity.class);
            intent.putExtra(PdfViewerActivity.FILE_URL, path);
            intent.putExtra(PdfViewerActivity.FILE_TITLE, pdfTitle);
            intent.putExtra(PdfViewerActivity.ENABLE_FILE_DOWNLOAD, false);
            intent.putExtra(PdfViewerActivity.FROM_ASSETS, fromAssets);
            if (toolbarTitleBehavior != null) {
                intent.putExtra(PdfViewerActivity.TITLE_BEHAVIOR, toolbarTitleBehavior.ordinal());
            }
            intent.putExtra(PdfViewerActivity.ENABLE_ZOOM, enableZoom);
            intent.putExtra(PdfViewerActivity.CACHE_STRATEGY, cacheStrategy.ordinal());
            setPDFFromPath(true);
            setSAVE_TO_DOWNLOADS(saveTo == saveTo.DOWNLOADS);
            return intent;
        }

        public final Intent launchPdfFromUrl(Context context, String pdfUrl, String pdfTitle, saveTo saveTo, boolean enableDownload, boolean enableZoom, Map<String, String> headers, ToolbarTitleBehavior toolbarTitleBehavior, CacheStrategy cacheStrategy) {
            Intrinsics.checkNotNullParameter(saveTo, "saveTo");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(cacheStrategy, "cacheStrategy");
            Intent intent = new Intent(context, (Class<?>) PdfViewerActivity.class);
            intent.putExtra(PdfViewerActivity.FILE_URL, pdfUrl);
            intent.putExtra(PdfViewerActivity.FILE_TITLE, pdfTitle);
            intent.putExtra(PdfViewerActivity.ENABLE_FILE_DOWNLOAD, enableDownload);
            intent.putExtra("headers", new HeaderData(headers));
            intent.putExtra(PdfViewerActivity.ENABLE_ZOOM, enableZoom);
            if (toolbarTitleBehavior != null) {
                intent.putExtra(PdfViewerActivity.TITLE_BEHAVIOR, toolbarTitleBehavior.ordinal());
            }
            intent.putExtra(PdfViewerActivity.CACHE_STRATEGY, cacheStrategy.ordinal());
            setPDFFromPath(false);
            setSAVE_TO_DOWNLOADS(saveTo == saveTo.DOWNLOADS);
            return intent;
        }

        public final void setEnableDownload(boolean z) {
            PdfViewerActivity.enableDownload = z;
        }

        public final void setFromAssets(boolean z) {
            PdfViewerActivity.isFromAssets = z;
        }

        public final void setPDFFromPath(boolean z) {
            PdfViewerActivity.isPDFFromPath = z;
        }

        public final void setSAVE_TO_DOWNLOADS(boolean z) {
            PdfViewerActivity.SAVE_TO_DOWNLOADS = z;
        }

        public final void setZoomEnabled(boolean z) {
            PdfViewerActivity.isZoomEnabled = z;
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$init$1, reason: invalid class name */
    /* JADX INFO: compiled from: PdfViewerActivity.kt */
    @Metadata(d1 = {"\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0003\n\u0002\b\u0004*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016J\b\u0010\u0004\u001a\u00020\u0003H\u0016J\b\u0010\u0005\u001a\u00020\u0003H\u0016J'\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\nH\u0016¢\u0006\u0002\u0010\fJ\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u0018\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\b2\u0006\u0010\u0015\u001a\u00020\bH\u0016¨\u0006\u0016"}, d2 = {"com/rajat/pdfviewer/PdfViewerActivity$init$1", "Lcom/rajat/pdfviewer/PdfRendererView$StatusCallBack;", "onPdfLoadStart", "", "onPdfRenderSuccess", "onPdfRenderStart", "onPdfLoadProgress", "progress", "", "downloadedBytes", "", "totalBytes", "(IJLjava/lang/Long;)V", "onPdfLoadSuccess", "absolutePath", "", "onError", "error", "", "onPageChanged", "currentPage", "totalPage", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class AnonymousClass1 implements PdfRendererView.StatusCallBack {
        AnonymousClass1() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Multi-variable type inference failed */
        public static final void onError$lambda$1(PdfViewerActivity pdfViewerActivity, Throwable th) {
            pdfViewerActivity.showProgressBar(false);
            pdfViewerActivity.showErrorDialog(ViewerStrings.INSTANCE.getMessageForError(ViewerStrings.INSTANCE.from((Context) pdfViewerActivity), th), pdfViewerActivity.isRetryable(th));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPdfLoadSuccess$lambda$0(PdfViewerActivity pdfViewerActivity, String str) {
            pdfViewerActivity.showProgressBar(false);
            pdfViewerActivity.setDownloadedFilePath(str);
            if (pdfViewerActivity.menuItem == null) {
                pdfViewerActivity.isDownloadButtonEnabled = true;
            } else {
                pdfViewerActivity.updateDownloadButtonState(true);
            }
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onError(final Throwable error) {
            Intrinsics.checkNotNullParameter(error, "error");
            final PdfViewerActivity pdfViewerActivity = PdfViewerActivity.this;
            pdfViewerActivity.runOnUiThread(new Runnable() { // from class: com.rajat.pdfviewer.PdfViewerActivity$init$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PdfViewerActivity.AnonymousClass1.onError$lambda$1(pdfViewerActivity, error);
                }
            });
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onPageChanged(int currentPage, int totalPage) {
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onPdfLoadProgress(int progress, long downloadedBytes, Long totalBytes) {
            PdfViewerActivity.this.showProgressBar(true);
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onPdfLoadStart() {
            PdfViewerActivity.this.showProgressBar(true);
            PdfViewerActivity.this.updateDownloadButtonState(false);
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onPdfLoadSuccess(final String absolutePath) {
            Intrinsics.checkNotNullParameter(absolutePath, "absolutePath");
            final PdfViewerActivity pdfViewerActivity = PdfViewerActivity.this;
            pdfViewerActivity.runOnUiThread(new Runnable() { // from class: com.rajat.pdfviewer.PdfViewerActivity$init$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    PdfViewerActivity.AnonymousClass1.onPdfLoadSuccess$lambda$0(pdfViewerActivity, absolutePath);
                }
            });
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onPdfRenderStart() {
        }

        @Override // com.rajat.pdfviewer.PdfRendererView.StatusCallBack
        public void onPdfRenderSuccess() {
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$initPdfViewerWithPath$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfViewerActivity.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity", f = "PdfViewerActivity.kt", i = {}, l = {401, 403}, m = "initPdfViewerWithPath", n = {}, s = {})
    static final class C00291 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C00291(Continuation<? super C00291> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= IntCompanionObject.MIN_VALUE;
            return PdfViewerActivity.this.initPdfViewerWithPath(null, this);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PdfViewerActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1", f = "PdfViewerActivity.kt", i = {}, l = {518, 519, 524}, m = "invokeSuspend", n = {}, s = {})
    static final class C00301 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $fileName;
        final /* synthetic */ String $filePath;
        int label;

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PdfViewerActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\t\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$1", f = "PdfViewerActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C00081 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Long>, Object> {
            final /* synthetic */ String $filePath;
            final /* synthetic */ Uri $uri;
            int label;
            final /* synthetic */ PdfViewerActivity this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00081(PdfViewerActivity pdfViewerActivity, Uri uri, String str, Continuation<? super C00081> continuation) {
                super(2, continuation);
                this.this$0 = pdfViewerActivity;
                this.$uri = uri;
                this.$filePath = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00081(this.this$0, this.$uri, this.$filePath, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Long> continuation) {
                return ((C00081) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws IOException {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                OutputStream outputStreamOpenOutputStream = this.this$0.getContentResolver().openOutputStream(this.$uri);
                if (outputStreamOpenOutputStream == null) {
                    return null;
                }
                OutputStream outputStream = outputStreamOpenOutputStream;
                try {
                    Long lBoxLong = Boxing.boxLong(ByteStreamsKt.copyTo$default(new FileInputStream(new File(this.$filePath)), outputStream, 0, 2, null));
                    CloseableKt.closeFinally(outputStream, null);
                    return lBoxLong;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(outputStream, th);
                        throw th2;
                    }
                }
            }
        }

        /* JADX INFO: renamed from: com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PdfViewerActivity.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$2", f = "PdfViewerActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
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
                String str = pdfViewerActivity.file_saved_to_downloads;
                if (str == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("file_saved_to_downloads");
                    str = null;
                }
                Toast.makeText(context, str, 0).show();
                return Unit.INSTANCE;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00301(String str, String str2, Continuation<? super C00301> continuation) {
            super(2, continuation);
            this.$fileName = str;
            this.$filePath = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return PdfViewerActivity.this.new C00301(this.$fileName, this.$filePath, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00301) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:19:0x007b, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.rajat.pdfviewer.PdfViewerActivity.C00301.AnonymousClass2(r8.this$0, null), r8) == r0) goto L20;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                r8 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r8.label
                r2 = 0
                r3 = 3
                r4 = 2
                r5 = 1
                if (r1 == 0) goto L26
                if (r1 == r5) goto L22
                if (r1 == r4) goto L1e
                if (r1 != r3) goto L16
                kotlin.ResultKt.throwOnFailure(r9)
                goto L7e
            L16:
                java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r9.<init>(r0)
                throw r9
            L1e:
                kotlin.ResultKt.throwOnFailure(r9)
                goto L63
            L22:
                kotlin.ResultKt.throwOnFailure(r9)
                goto L44
            L26:
                kotlin.ResultKt.throwOnFailure(r9)
                com.rajat.pdfviewer.util.FileUtils r9 = com.rajat.pdfviewer.util.FileUtils.INSTANCE
                com.rajat.pdfviewer.PdfViewerActivity r1 = com.rajat.pdfviewer.PdfViewerActivity.this
                android.content.ContentResolver r1 = r1.getContentResolver()
                java.lang.String r6 = "getContentResolver(...)"
                kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r1, r6)
                java.lang.String r6 = r8.$fileName
                r7 = r8
                kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7
                r8.label = r5
                java.lang.Object r9 = r9.createPdfDocumentUri(r1, r6, r7)
                if (r9 != r0) goto L44
                goto L7d
            L44:
                android.net.Uri r9 = (android.net.Uri) r9
                kotlinx.coroutines.CoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getIO()
                kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$1 r5 = new com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$1
                com.rajat.pdfviewer.PdfViewerActivity r6 = com.rajat.pdfviewer.PdfViewerActivity.this
                java.lang.String r7 = r8.$filePath
                r5.<init>(r6, r9, r7, r2)
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5
                r9 = r8
                kotlin.coroutines.Continuation r9 = (kotlin.coroutines.Continuation) r9
                r8.label = r4
                java.lang.Object r9 = kotlinx.coroutines.BuildersKt.withContext(r1, r5, r9)
                if (r9 != r0) goto L63
                goto L7d
            L63:
                kotlinx.coroutines.MainCoroutineDispatcher r9 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r9 = (kotlin.coroutines.CoroutineContext) r9
                com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$2 r1 = new com.rajat.pdfviewer.PdfViewerActivity$saveFileToPublicDirectoryScopedStorage$1$2
                com.rajat.pdfviewer.PdfViewerActivity r4 = com.rajat.pdfviewer.PdfViewerActivity.this
                r1.<init>(r4, r2)
                kotlin.jvm.functions.Function2 r1 = (kotlin.jvm.functions.Function2) r1
                r2 = r8
                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                r8.label = r3
                java.lang.Object r9 = kotlinx.coroutines.BuildersKt.withContext(r9, r1, r2)
                if (r9 != r0) goto L7e
            L7d:
                return r0
            L7e:
                kotlin.Unit r9 = kotlin.Unit.INSTANCE
                return r9
            */
            throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfViewerActivity.C00301.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public PdfViewerActivity() {
        final ComponentActivity componentActivity = (ComponentActivity) this;
        final Function0 function0 = null;
        this.viewModel = new ViewModelLazy(Reflection.getOrCreateKotlinClass(PdfViewerViewModel.class), new Function0<ViewModelStore>() { // from class: com.rajat.pdfviewer.PdfViewerActivity$special$$inlined$viewModels$default$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelStore invoke() {
                return componentActivity.getViewModelStore();
            }
        }, new Function0<ViewModelProvider.Factory>() { // from class: com.rajat.pdfviewer.PdfViewerActivity$special$$inlined$viewModels$default$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelProvider.Factory invoke() {
                return componentActivity.getDefaultViewModelProviderFactory();
            }
        }, new Function0<CreationExtras>() { // from class: com.rajat.pdfviewer.PdfViewerActivity$special$$inlined$viewModels$default$3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final CreationExtras invoke() {
                CreationExtras creationExtras;
                Function0 function1 = function0;
                return (function1 == null || (creationExtras = (CreationExtras) function1.invoke()) == null) ? componentActivity.getDefaultViewModelCreationExtras() : creationExtras;
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void applyEdgeToEdge(Window window) {
        boolean zIsDarkModeEnabled = EdgeToEdgeHelper.INSTANCE.isDarkModeEnabled(getResources().getConfiguration().uiMode);
        Intent intent = getIntent();
        Intrinsics.checkNotNullExpressionValue(intent, "getIntent(...)");
        int toolbarColor = ToolbarStyle.INSTANCE.from((Context) this, intent).getToolbarColor();
        ActivityPdfViewerBinding activityPdfViewerBinding = null;
        EdgeToEdge.enable$default((ComponentActivity) this, zIsDarkModeEnabled ? SystemBarStyle.Companion.dark(toolbarColor) : SystemBarStyle.Companion.light(toolbarColor, toolbarColor), (SystemBarStyle) null, 2, (Object) null);
        EdgeToEdgeHelper edgeToEdgeHelper = EdgeToEdgeHelper.INSTANCE;
        ActivityPdfViewerBinding activityPdfViewerBinding2 = this.binding;
        if (activityPdfViewerBinding2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
        } else {
            activityPdfViewerBinding = activityPdfViewerBinding2;
        }
        View root = activityPdfViewerBinding.getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "getRoot(...)");
        EdgeToEdgeHelper.applyInsets$default(edgeToEdgeHelper, window, root, zIsDarkModeEnabled, null, 8, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void applyThemeAttributes() {
        ViewerStyle viewerStyleFrom = ViewerStyle.INSTANCE.from((Context) this);
        ActivityPdfViewerBinding activityPdfViewerBinding = this.binding;
        if (activityPdfViewerBinding == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding = null;
        }
        viewerStyleFrom.applyTo(activityPdfViewerBinding);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void checkAndStartDownload() {
        if (Build.VERSION.SDK_INT >= 30) {
            startDownload();
        } else if (ContextCompat.checkSelfPermission((Context) this, "android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            startDownload();
        } else {
            this.requestPermissionLauncher.launch("android.permission.WRITE_EXTERNAL_STORAGE");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void configureToolbar() {
        Intent intent = getIntent();
        Intrinsics.checkNotNullExpressionValue(intent, "getIntent(...)");
        ToolbarStyle toolbarStyleFrom = ToolbarStyle.INSTANCE.from((Context) this, intent);
        String stringExtra = getIntent().getStringExtra(FILE_TITLE);
        if (stringExtra == null) {
            stringExtra = "PDF";
        }
        try {
            ActionBar supportActionBar = getSupportActionBar();
            if (supportActionBar != null) {
                supportActionBar.hide();
            }
        } catch (IllegalStateException e) {
            Log.w("PdfViewer", "supportActionBar check failed: " + e.getMessage());
        }
        ActivityPdfViewerBinding activityPdfViewerBinding = this.binding;
        ActivityPdfViewerBinding activityPdfViewerBinding2 = null;
        if (activityPdfViewerBinding == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding = null;
        }
        activityPdfViewerBinding.myToolbar.setVisibility(0);
        try {
            ActivityPdfViewerBinding activityPdfViewerBinding3 = this.binding;
            if (activityPdfViewerBinding3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("binding");
                activityPdfViewerBinding3 = null;
            }
            setSupportActionBar(activityPdfViewerBinding3.myToolbar);
            ActionBar supportActionBar2 = getSupportActionBar();
            if (supportActionBar2 != null) {
                supportActionBar2.setDisplayShowTitleEnabled(false);
            }
        } catch (IllegalStateException e2) {
            Log.e("PdfViewer", "Can't setSupportActionBar(): " + e2.getMessage());
        }
        ActivityPdfViewerBinding activityPdfViewerBinding4 = this.binding;
        if (activityPdfViewerBinding4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding4 = null;
        }
        MaterialToolbar myToolbar = activityPdfViewerBinding4.myToolbar;
        Intrinsics.checkNotNullExpressionValue(myToolbar, "myToolbar");
        Toolbar toolbar = (Toolbar) myToolbar;
        ActivityPdfViewerBinding activityPdfViewerBinding5 = this.binding;
        if (activityPdfViewerBinding5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding5 = null;
        }
        TextView toolbarTitle = activityPdfViewerBinding5.toolbarTitle;
        Intrinsics.checkNotNullExpressionValue(toolbarTitle, "toolbarTitle");
        toolbarStyleFrom.applyTo(toolbar, toolbarTitle);
        ActivityPdfViewerBinding activityPdfViewerBinding6 = this.binding;
        if (activityPdfViewerBinding6 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
        } else {
            activityPdfViewerBinding2 = activityPdfViewerBinding6;
        }
        activityPdfViewerBinding2.toolbarTitle.setText(stringExtra);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createFileLauncher$lambda$12(PdfViewerActivity pdfViewerActivity, ActivityResult result) {
        Intent data;
        Uri data2;
        Intrinsics.checkNotNullParameter(result, "result");
        if (result.getResultCode() != -1 || (data = result.getData()) == null || (data2 = data.getData()) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope((LifecycleOwner) pdfViewerActivity), Dispatchers.getIO(), null, new PdfViewerActivity$createFileLauncher$1$1$1(pdfViewerActivity, data2, null), 2, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void extractIntentExtras() {
        enableDownload = getIntent().getBooleanExtra(ENABLE_FILE_DOWNLOAD, false);
        isFromAssets = getIntent().getBooleanExtra(FROM_ASSETS, false);
        HeaderData headerData = Build.VERSION.SDK_INT >= 33 ? (HeaderData) getIntent().getParcelableExtra("headers", HeaderData.class) : (HeaderData) getIntent().getParcelableExtra("headers");
        if (headerData == null) {
            headerData = new HeaderData(MapsKt.emptyMap());
        }
        this.headers = headerData;
        isZoomEnabled = getIntent().getBooleanExtra(ENABLE_ZOOM, true);
        int intExtra = getIntent().getIntExtra(CACHE_STRATEGY, CacheStrategy.MAXIMIZE_PERFORMANCE.ordinal());
        EnumEntries<CacheStrategy> entries = CacheStrategy.getEntries();
        this.cacheStrategy = (intExtra < 0 || intExtra >= entries.size()) ? CacheStrategy.MAXIMIZE_PERFORMANCE : entries.get(intExtra);
        ViewerStrings viewerStringsFrom = ViewerStrings.INSTANCE.from((Context) this);
        this.error_pdf_corrupted = viewerStringsFrom.getErrorPdfCorrupted();
        this.error_no_internet_connection = viewerStringsFrom.getErrorNoInternet();
        this.file_saved_successfully = viewerStringsFrom.getFileSavedSuccessfully();
        this.file_saved_to_downloads = viewerStringsFrom.getFileSavedToDownloads();
        this.file_not_downloaded_yet = viewerStringsFrom.getFileNotDownloadedYet();
        this.permission_required = viewerStringsFrom.getPermissionRequired();
        this.permission_required_title = viewerStringsFrom.getPermissionRequiredTitle();
        this.pdf_viewer_error = viewerStringsFrom.getGenericError();
        this.pdf_viewer_retry = viewerStringsFrom.getRetry();
        this.pdf_viewer_cancel = viewerStringsFrom.getCancel();
        this.pdf_viewer_grant = viewerStringsFrom.getGrant();
    }

    private final PdfViewerViewModel getViewModel() {
        return (PdfViewerViewModel) this.viewModel.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public final void init() {
        String string;
        ActivityPdfViewerBinding activityPdfViewerBinding = this.binding;
        String str = null;
        if (activityPdfViewerBinding == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding = null;
        }
        activityPdfViewerBinding.pdfView.setStatusListener(new AnonymousClass1());
        Bundle extras = getIntent().getExtras();
        if (extras == null || (string = extras.getString(FILE_URL)) == null) {
            return;
        }
        this.fileUrl = string;
        if (isPDFFromPath) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope((LifecycleOwner) this), null, null, new PdfViewerActivity$init$2$1(this, string, null), 3, null);
            return;
        }
        Context context = (Context) this;
        if (NetworkUtil.INSTANCE.checkInternetConnection(context)) {
            loadFileFromNetwork(string);
            return;
        }
        String str2 = this.error_no_internet_connection;
        if (str2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("error_no_internet_connection");
        } else {
            str = str2;
        }
        Toast.makeText(context, str, 0).show();
    }

    private final void initPdfViewer(String fileUrl) {
        HeaderData headerData;
        CacheStrategy cacheStrategy;
        if (TextUtils.isEmpty(fileUrl)) {
            onPdfError("");
        }
        try {
            ActivityPdfViewerBinding activityPdfViewerBinding = this.binding;
            if (activityPdfViewerBinding == null) {
                Intrinsics.throwUninitializedPropertyAccessException("binding");
                activityPdfViewerBinding = null;
            }
            activityPdfViewerBinding.pdfView.setZoomEnabled(isZoomEnabled);
            ActivityPdfViewerBinding activityPdfViewerBinding2 = this.binding;
            if (activityPdfViewerBinding2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("binding");
                activityPdfViewerBinding2 = null;
            }
            PdfRendererView pdfRendererView = activityPdfViewerBinding2.pdfView;
            Intrinsics.checkNotNull(fileUrl);
            HeaderData headerData2 = this.headers;
            if (headerData2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("headers");
                headerData = null;
            } else {
                headerData = headerData2;
            }
            LifecycleCoroutineScope lifecycleScope = LifecycleOwnerKt.getLifecycleScope((LifecycleOwner) this);
            Lifecycle lifecycle = getLifecycle();
            CacheStrategy cacheStrategy2 = this.cacheStrategy;
            if (cacheStrategy2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("cacheStrategy");
                cacheStrategy = null;
            } else {
                cacheStrategy = cacheStrategy2;
            }
            pdfRendererView.initWithUrl(fileUrl, headerData, lifecycleScope, lifecycle, cacheStrategy);
        } catch (Exception e) {
            onPdfError(e.toString());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x008c, code lost:
    
        if (r8 == r1) goto L34;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object initPdfViewerWithPath(java.lang.String r7, kotlin.coroutines.Continuation<? super kotlin.Unit> r8) {
        /*
            Method dump skipped, instruction units count: 203
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.rajat.pdfviewer.PdfViewerActivity.initPdfViewerWithPath(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isRetryable(Throwable error) {
        String message;
        String message2;
        return (error instanceof UnknownHostException) || (error instanceof SocketTimeoutException) || ((message = error.getMessage()) != null && StringsKt.contains$default((CharSequence) message, (CharSequence) "Failed to download", false, 2, (Object) null)) || ((message2 = error.getMessage()) != null && StringsKt.contains$default((CharSequence) message2, (CharSequence) "Incomplete download", false, 2, (Object) null));
    }

    private final void loadFileFromNetwork(String fileUrl) {
        initPdfViewer(fileUrl);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void onPdfError(String e) {
        Log.e("Pdf render error", e);
        AlertDialog.Builder builder = new AlertDialog.Builder((Context) this);
        String str = this.pdf_viewer_error;
        if (str == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_error");
            str = null;
        }
        AlertDialog.Builder title = builder.setTitle(str);
        String str2 = this.error_pdf_corrupted;
        if (str2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("error_pdf_corrupted");
            str2 = null;
        }
        AlertDialog.Builder message = title.setMessage(str2);
        String str3 = this.pdf_viewer_retry;
        if (str3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_retry");
            str3 = null;
        }
        AlertDialog.Builder positiveButton = message.setPositiveButton(str3, new DialogInterface.OnClickListener() { // from class: com.rajat.pdfviewer.PdfViewerActivity$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PdfViewerActivity.onPdfError$lambda$6(this.f$0, dialogInterface, i);
            }
        });
        String str4 = this.pdf_viewer_cancel;
        if (str4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_cancel");
            str4 = null;
        }
        positiveButton.setNegativeButton(str4, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onPdfError$lambda$6(final PdfViewerActivity pdfViewerActivity, DialogInterface dialogInterface, int i) {
        pdfViewerActivity.runOnUiThread(new Runnable() { // from class: com.rajat.pdfviewer.PdfViewerActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.init();
            }
        });
    }

    private final void promptUserForLocation(String fileName) {
        Intent intent = new Intent("android.intent.action.CREATE_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("application/pdf");
        intent.putExtra("android.intent.extra.TITLE", fileName);
        this.createFileLauncher.launch(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void requestPermissionLauncher$lambda$8(final PdfViewerActivity pdfViewerActivity, boolean z) {
        if (z) {
            pdfViewerActivity.startDownload();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder((Context) pdfViewerActivity);
        String str = pdfViewerActivity.permission_required_title;
        if (str == null) {
            Intrinsics.throwUninitializedPropertyAccessException("permission_required_title");
            str = null;
        }
        AlertDialog.Builder title = builder.setTitle(str);
        String str2 = pdfViewerActivity.permission_required;
        if (str2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("permission_required");
            str2 = null;
        }
        AlertDialog.Builder message = title.setMessage(str2);
        String str3 = pdfViewerActivity.pdf_viewer_grant;
        if (str3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_grant");
            str3 = null;
        }
        AlertDialog.Builder positiveButton = message.setPositiveButton(str3, new DialogInterface.OnClickListener() { // from class: com.rajat.pdfviewer.PdfViewerActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PdfViewerActivity.requestPermissionLauncher$lambda$8$lambda$7(this.f$0, dialogInterface, i);
            }
        });
        String str4 = pdfViewerActivity.pdf_viewer_cancel;
        if (str4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_cancel");
            str4 = null;
        }
        positiveButton.setNegativeButton(str4, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestPermissionLauncher$lambda$8$lambda$7(PdfViewerActivity pdfViewerActivity, DialogInterface dialog, int i) {
        Intrinsics.checkNotNullParameter(dialog, "dialog");
        pdfViewerActivity.requestStoragePermission();
    }

    private final void requestStoragePermission() {
        this.requestPermissionLauncher.launch("android.permission.WRITE_EXTERNAL_STORAGE");
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void saveFileToPublicDirectoryLegacy(String filePath, String fileName) {
        FilesKt.copyTo$default(new File(filePath), new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), fileName), true, 0, 4, null);
        Context context = (Context) this;
        String str = this.file_saved_to_downloads;
        if (str == null) {
            Intrinsics.throwUninitializedPropertyAccessException("file_saved_to_downloads");
            str = null;
        }
        Toast.makeText(context, str, 0).show();
    }

    private final void saveFileToPublicDirectoryScopedStorage(String filePath, String fileName) {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope((LifecycleOwner) this), null, null, new C00301(fileName, filePath, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public final void showErrorDialog(String message, boolean shouldRetry) {
        Context context = (Context) this;
        AlertDialog.Builder message2 = new AlertDialog.Builder(context).setTitle(ViewerStrings.INSTANCE.from(context).getErrorDialogTitle()).setMessage(message);
        if (shouldRetry) {
            String str = this.pdf_viewer_retry;
            if (str == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_retry");
                str = null;
            }
            message2.setPositiveButton(str, new DialogInterface.OnClickListener() { // from class: com.rajat.pdfviewer.PdfViewerActivity$$ExternalSyntheticLambda3
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    PdfViewerActivity.showErrorDialog$lambda$3(this.f$0, dialogInterface, i);
                }
            });
        }
        String str2 = this.pdf_viewer_cancel;
        if (str2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("pdf_viewer_cancel");
            str2 = null;
        }
        message2.setNegativeButton(str2, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showErrorDialog$lambda$3(PdfViewerActivity pdfViewerActivity, DialogInterface dialogInterface, int i) {
        pdfViewerActivity.loadFileFromNetwork(pdfViewerActivity.fileUrl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showProgressBar(boolean z) {
        ActivityPdfViewerBinding activityPdfViewerBinding = this.binding;
        if (activityPdfViewerBinding == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding = null;
        }
        activityPdfViewerBinding.progressBar.setVisibility(z ? 0 : 8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateDownloadButtonState(boolean isEnabled) {
        this.isDownloadButtonEnabled = isEnabled;
        MenuItem menuItem = this.menuItem;
        if (menuItem != null) {
            menuItem.setEnabled(isEnabled);
            Drawable icon = menuItem.getIcon();
            if (icon != null) {
                icon.setAlpha(isEnabled ? 255 : 100);
            }
        }
    }

    public final String getDownloadedFilePath() {
        return this.downloadedFilePath;
    }

    public final boolean isDownloadButtonVisible() {
        MenuItem menuItem = this.menuItem;
        return menuItem != null && menuItem.isVisible();
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void onCreate(Bundle savedInstanceState) {
        setTheme(R.style.Theme_PdfView_SelectedTheme);
        ThemeValidator.INSTANCE.validatePdfViewerTheme((Context) this);
        super.onCreate(savedInstanceState);
        ActivityPdfViewerBinding activityPdfViewerBindingInflate = ActivityPdfViewerBinding.inflate(getLayoutInflater());
        this.binding = activityPdfViewerBindingInflate;
        if (activityPdfViewerBindingInflate == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBindingInflate = null;
        }
        setContentView(activityPdfViewerBindingInflate.getRoot());
        if (Build.VERSION.SDK_INT >= 34) {
            Window window = getWindow();
            Intrinsics.checkNotNullExpressionValue(window, "getWindow(...)");
            applyEdgeToEdge(window);
        }
        configureToolbar();
        applyThemeAttributes();
        extractIntentExtras();
        init();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean onCreateOptionsMenu(Menu menu) {
        Drawable icon;
        Drawable drawableMutate;
        Intrinsics.checkNotNullParameter(menu, "menu");
        MenuInflater menuInflater = getMenuInflater();
        Intrinsics.checkNotNullExpressionValue(menuInflater, "getMenuInflater(...)");
        menuInflater.inflate(R.menu.menu, menu);
        MenuItem menuItemFindItem = menu.findItem(R.id.download);
        this.menuItem = menuItemFindItem;
        if (menuItemFindItem != null) {
            menuItemFindItem.setVisible(enableDownload);
        }
        Intent intent = getIntent();
        Intrinsics.checkNotNullExpressionValue(intent, "getIntent(...)");
        ToolbarStyle toolbarStyleFrom = ToolbarStyle.INSTANCE.from((Context) this, intent);
        MenuItem menuItem = this.menuItem;
        if (menuItem != null && (icon = menuItem.getIcon()) != null && (drawableMutate = icon.mutate()) != null) {
            Drawable drawableWrap = DrawableCompat.wrap(drawableMutate);
            Intrinsics.checkNotNullExpressionValue(drawableWrap, "wrap(...)");
            DrawableCompat.setTint(drawableWrap, toolbarStyleFrom.getDownloadIconTint());
            MenuItem menuItem2 = this.menuItem;
            if (menuItem2 != null) {
                menuItem2.setIcon(drawableWrap);
            }
        }
        updateDownloadButtonState(this.isDownloadButtonEnabled);
        return true;
    }

    protected void onDestroy() {
        super.onDestroy();
        ActivityPdfViewerBinding activityPdfViewerBinding = this.binding;
        if (activityPdfViewerBinding == null) {
            Intrinsics.throwUninitializedPropertyAccessException("binding");
            activityPdfViewerBinding = null;
        }
        activityPdfViewerBinding.pdfView.closePdfRender();
    }

    public boolean onOptionsItemSelected(MenuItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        int itemId = item.getItemId();
        if (itemId == R.id.download) {
            checkAndStartDownload();
            return true;
        }
        if (itemId != 16908332) {
            return super.onOptionsItemSelected(item);
        }
        finish();
        return true;
    }

    public final void setDownloadedFilePath(String str) {
        this.downloadedFilePath = str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void startDownload() {
        String stringExtra = getIntent().getStringExtra(FILE_TITLE);
        if (stringExtra == null) {
            stringExtra = "downloaded_file.pdf";
        }
        String str = this.downloadedFilePath;
        if (str == null) {
            Context context = (Context) this;
            String str2 = this.file_not_downloaded_yet;
            if (str2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("file_not_downloaded_yet");
                str2 = null;
            }
            Toast.makeText(context, str2, 0).show();
            return;
        }
        if (!SAVE_TO_DOWNLOADS) {
            promptUserForLocation(stringExtra);
        } else if (Build.VERSION.SDK_INT >= 29) {
            saveFileToPublicDirectoryScopedStorage(str, stringExtra);
        } else {
            saveFileToPublicDirectoryLegacy(str, stringExtra);
        }
    }
}
