package com.rajat.pdfviewer.util;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.pdf.PdfRenderer;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.util.Log;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jdk7.AutoCloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.IntCompanionObject;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;

/* JADX INFO: compiled from: FileUtils.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010\u000bJ\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0007J\u001e\u0010\u0011\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\u0013H\u0086@¢\u0006\u0002\u0010\u0014J\u001e\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010\u0019J\u000e\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u001b\u001a\u00020\u0005J\u001a\u0010\u001c\u001a\u00020\r2\u0006\u0010\b\u001a\u00020\t2\n\b\u0002\u0010\u001d\u001a\u0004\u0018\u00010\u0005J2\u0010\u001e\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u001f\u001a\u00020\u00072\u0006\u0010 \u001a\u00020!2\u0012\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\r0#J\u0018\u0010$\u001a\u00020%2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0007H\u0086@¢\u0006\u0002\u0010&J\u0018\u0010'\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u00012\b\b\u0002\u0010)\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006*"}, d2 = {"Lcom/rajat/pdfviewer/util/FileUtils;", "", "<init>", "()V", "TAG", "", "fileFromAsset", "Ljava/io/File;", "context", "Landroid/content/Context;", "assetName", "(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "copy", "", "inputStream", "Ljava/io/InputStream;", "output", "uriToFile", DbHelper.KEY_ATTACHMENT_URI, "Landroid/net/Uri;", "(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "createPdfDocumentUri", "contentResolver", "Landroid/content/ContentResolver;", "fileName", "(Landroid/content/ContentResolver;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getCachedFileName", "url", "clearPdfCache", "exceptFileName", "writeFile", "file", "totalLength", "", "onProgress", "Lkotlin/Function1;", "isValidPdf", "", "(Ljava/io/File;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "cachedFileNameWithFormat", "name", "format", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class FileUtils {
    public static final int $stable = 0;
    public static final FileUtils INSTANCE = new FileUtils();
    private static final String TAG = "PdfValidator";

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.FileUtils$createPdfDocumentUri$2, reason: invalid class name */
    /* JADX INFO: compiled from: FileUtils.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Landroid/net/Uri;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.FileUtils$createPdfDocumentUri$2", f = "FileUtils.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Uri>, Object> {
        final /* synthetic */ ContentResolver $contentResolver;
        final /* synthetic */ String $fileName;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(ContentResolver contentResolver, String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$contentResolver = contentResolver;
            this.$fileName = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$contentResolver, this.$fileName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Uri> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", this.$fileName);
            contentValues.put(DbHelper.KEY_ATTACHMENT_MIME_TYPE, "application/pdf");
            if (Build.VERSION.SDK_INT >= 29) {
                contentValues.put("relative_path", Environment.DIRECTORY_DOCUMENTS);
            }
            Uri uriInsert = this.$contentResolver.insert(MediaStore.Files.getContentUri("external"), contentValues);
            if (uriInsert != null) {
                return uriInsert;
            }
            throw new IOException("Failed to create new MediaStore record.");
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.FileUtils$fileFromAsset$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FileUtils.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Ljava/io/File;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.FileUtils$fileFromAsset$2", f = "FileUtils.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00342 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super File>, Object> {
        final /* synthetic */ String $assetName;
        final /* synthetic */ Context $context;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00342(Context context, String str, Continuation<? super C00342> continuation) {
            super(2, continuation);
            this.$context = context;
            this.$assetName = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00342(this.$context, this.$assetName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super File> continuation) {
            return ((C00342) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            File parentFile;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            File file = new File(this.$context.getCacheDir(), this.$assetName);
            if (StringsKt.contains$default((CharSequence) this.$assetName, (CharSequence) "/", false, 2, (Object) null) && (parentFile = file.getParentFile()) != null) {
                Boxing.boxBoolean(parentFile.mkdirs());
            }
            FileUtils fileUtils = FileUtils.INSTANCE;
            InputStream inputStreamOpen = this.$context.getAssets().open(this.$assetName);
            Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "open(...)");
            fileUtils.copy(inputStreamOpen, file);
            return file;
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.FileUtils$isValidPdf$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FileUtils.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.FileUtils$isValidPdf$2", f = "FileUtils.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00352 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ File $file;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00352(File file, Continuation<? super C00352> continuation) {
            super(2, continuation);
            this.$file = file;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00352(this.$file, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C00352) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            File file = this.$file;
            boolean z = false;
            if (file == null || !file.exists() || this.$file.length() < 4) {
                Log.e(FileUtils.TAG, "Validation failed: File is null, does not exist, or is too small.");
                return Boxing.boxBoolean(false);
            }
            try {
                FileInputStream fileInputStream = new FileInputStream(this.$file);
                File file2 = this.$file;
                try {
                    byte[] bArr = new byte[LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY];
                    if (fileInputStream.read(bArr) == -1) {
                        Log.e(FileUtils.TAG, "Validation failed: Unable to read file content.");
                        Boolean boolBoxBoolean = Boxing.boxBoolean(false);
                        CloseableKt.closeFinally(fileInputStream, null);
                        return boolBoxBoolean;
                    }
                    int iIndexOf$default = StringsKt.indexOf$default((CharSequence) new String(bArr, Charsets.US_ASCII), "%PDF", 0, false, 6, (Object) null);
                    if (iIndexOf$default == -1) {
                        Log.e(FileUtils.TAG, "Validation failed: `%PDF` signature not found in first 1024 bytes.");
                        Boolean boolBoxBoolean2 = Boxing.boxBoolean(false);
                        CloseableKt.closeFinally(fileInputStream, null);
                        return boolBoxBoolean2;
                    }
                    Log.d(FileUtils.TAG, "PDF signature found at byte offset: " + iIndexOf$default);
                    ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(file2, 268435456);
                    try {
                        PdfRenderer pdfRenderer = new PdfRenderer(parcelFileDescriptorOpen);
                        try {
                            PdfRenderer pdfRenderer2 = pdfRenderer;
                            if (pdfRenderer2.getPageCount() <= 0) {
                                Log.e(FileUtils.TAG, "Validation failed: PDF has no pages.");
                                Boolean boolBoxBoolean3 = Boxing.boxBoolean(false);
                                AutoCloseableKt.closeFinally(pdfRenderer, null);
                                CloseableKt.closeFinally(parcelFileDescriptorOpen, null);
                                CloseableKt.closeFinally(fileInputStream, null);
                                return boolBoxBoolean3;
                            }
                            Log.d(FileUtils.TAG, "Validation successful: PDF is valid with " + pdfRenderer2.getPageCount() + " pages.");
                            AutoCloseableKt.closeFinally(pdfRenderer, null);
                            CloseableKt.closeFinally(parcelFileDescriptorOpen, null);
                            CloseableKt.closeFinally(fileInputStream, null);
                            z = true;
                            return Boxing.boxBoolean(z);
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                AutoCloseableKt.closeFinally(pdfRenderer, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            CloseableKt.closeFinally(parcelFileDescriptorOpen, th3);
                            throw th4;
                        }
                    }
                    return Boxing.boxBoolean(z);
                } catch (Throwable th5) {
                    try {
                        throw th5;
                    } catch (Throwable th6) {
                        CloseableKt.closeFinally(fileInputStream, th5);
                        throw th6;
                    }
                }
            } catch (Exception e) {
                Log.e(FileUtils.TAG, "Validation failed: " + e.getMessage(), e);
            }
            Log.e(FileUtils.TAG, "Validation failed: " + e.getMessage(), e);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.FileUtils$uriToFile$1, reason: invalid class name */
    /* JADX INFO: compiled from: FileUtils.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.FileUtils", f = "FileUtils.kt", i = {}, l = {43}, m = "uriToFile", n = {}, s = {})
    static final class AnonymousClass1 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= IntCompanionObject.MIN_VALUE;
            return FileUtils.this.uriToFile(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.FileUtils$uriToFile$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FileUtils.kt */
    @Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Ljava/io/File;", "kotlin.jvm.PlatformType", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.FileUtils$uriToFile$2", f = "FileUtils.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00362 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super File>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ Uri $uri;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00362(Context context, Uri uri, Continuation<? super C00362> continuation) {
            super(2, continuation);
            this.$context = context;
            this.$uri = uri;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00362(this.$context, this.$uri, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super File> continuation) {
            return ((C00362) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            InputStream inputStreamOpenInputStream = this.$context.getContentResolver().openInputStream(this.$uri);
            if (inputStreamOpenInputStream == null) {
                throw new IOException("Failed to open URI: " + this.$uri);
            }
            File fileCreateTempFile = File.createTempFile("pdf_temp", ".pdf", this.$context.getCacheDir());
            InputStream inputStream = inputStreamOpenInputStream;
            try {
                Intrinsics.checkNotNull(fileCreateTempFile);
                ByteStreamsKt.copyTo$default(inputStream, new FileOutputStream(fileCreateTempFile), 0, 2, null);
                CloseableKt.closeFinally(inputStream, null);
                return fileCreateTempFile;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(inputStream, th);
                    throw th2;
                }
            }
        }
    }

    private FileUtils() {
    }

    public static /* synthetic */ String cachedFileNameWithFormat$default(FileUtils fileUtils, Object obj, String str, int i, Object obj2) {
        if ((i & 2) != 0) {
            str = ".jpg";
        }
        return fileUtils.cachedFileNameWithFormat(obj, str);
    }

    public static /* synthetic */ void clearPdfCache$default(FileUtils fileUtils, Context context, String str, int i, Object obj) {
        if ((i & 2) != 0) {
            str = null;
        }
        fileUtils.clearPdfCache(context, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean clearPdfCache$lambda$3(String str, File file, String str2) {
        Intrinsics.checkNotNull(str2);
        return StringsKt.endsWith$default(str2, ".pdf", false, 2, (Object) null) && !Intrinsics.areEqual(str2, str);
    }

    public final String cachedFileNameWithFormat(Object name, String format) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(format, "format");
        return name + format;
    }

    public final void clearPdfCache(Context context, final String exceptFileName) {
        Intrinsics.checkNotNullParameter(context, "context");
        File[] fileArrListFiles = context.getCacheDir().listFiles(new FilenameFilter() { // from class: com.rajat.pdfviewer.util.FileUtils$$ExternalSyntheticLambda0
            @Override // java.io.FilenameFilter
            public final boolean accept(File file, String str) {
                return FileUtils.clearPdfCache$lambda$3(exceptFileName, file, str);
            }
        });
        if (fileArrListFiles != null) {
            for (File file : fileArrListFiles) {
                file.delete();
            }
        }
    }

    public final void copy(InputStream inputStream, File output) throws IOException {
        Intrinsics.checkNotNullParameter(inputStream, "inputStream");
        Intrinsics.checkNotNullParameter(output, "output");
        InputStream inputStream2 = inputStream;
        try {
            InputStream inputStream3 = inputStream2;
            FileOutputStream fileOutputStream = new FileOutputStream(output);
            try {
                FileOutputStream fileOutputStream2 = fileOutputStream;
                byte[] bArr = new byte[LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY];
                while (true) {
                    int i = inputStream3.read(bArr);
                    if (i == -1) {
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(fileOutputStream, null);
                        Unit unit2 = Unit.INSTANCE;
                        CloseableKt.closeFinally(inputStream2, null);
                        return;
                    }
                    fileOutputStream2.write(bArr, 0, i);
                    try {
                        throw th;
                    } catch (Throwable th) {
                        CloseableKt.closeFinally(inputStream2, th);
                        throw th;
                    }
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(fileOutputStream, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            throw th4;
        }
    }

    public final Object createPdfDocumentUri(ContentResolver contentResolver, String str, Continuation<? super Uri> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(contentResolver, str, null), continuation);
    }

    public final Object fileFromAsset(Context context, String str, Continuation<? super File> continuation) throws IOException {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00342(context, str, null), continuation);
    }

    public final String getCachedFileName(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return CacheHelper.INSTANCE.getCacheKey(url) + ".pdf";
    }

    public final Object isValidPdf(File file, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00352(file, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object uriToFile(Context context, Uri uri, Continuation<? super File> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & IntCompanionObject.MIN_VALUE) != 0) {
                anonymousClass1.label -= IntCompanionObject.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objWithContext = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objWithContext);
            CoroutineDispatcher io2 = Dispatchers.getIO();
            C00362 c00362 = new C00362(context, uri, null);
            anonymousClass1.label = 1;
            objWithContext = BuildersKt.withContext(io2, c00362, anonymousClass1);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objWithContext);
        }
        Intrinsics.checkNotNullExpressionValue(objWithContext, "withContext(...)");
        return objWithContext;
    }

    public final void writeFile(InputStream inputStream, File file, long totalLength, Function1<? super Long, Unit> onProgress) throws IOException {
        Intrinsics.checkNotNullParameter(inputStream, "inputStream");
        Intrinsics.checkNotNullParameter(file, "file");
        Intrinsics.checkNotNullParameter(onProgress, "onProgress");
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            FileOutputStream fileOutputStream2 = fileOutputStream;
            byte[] bArr = new byte[8192];
            long j = 0;
            while (true) {
                int i = inputStream.read(bArr);
                if (i == -1) {
                    fileOutputStream2.flush();
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(fileOutputStream, null);
                    return;
                }
                fileOutputStream2.write(bArr, 0, i);
                j += (long) i;
                try {
                    onProgress.invoke(Long.valueOf(j));
                } catch (Exception e) {
                    Log.w(TAG, "Progress callback failed: " + e.getMessage(), e);
                }
                try {
                    throw th;
                } catch (Throwable th) {
                    CloseableKt.closeFinally(fileOutputStream, th);
                    throw th;
                }
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
