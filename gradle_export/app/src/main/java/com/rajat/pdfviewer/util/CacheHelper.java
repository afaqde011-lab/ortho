package com.rajat.pdfviewer.util;

import android.util.Log;
import java.io.File;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;
import org.apache.http.HttpHost;

/* JADX INFO: compiled from: CacheHelper.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\n\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J6\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000eH\u0086@¢\u0006\u0002\u0010\u000fJ \u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\u0007H\u0002J \u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0010\u0010\u0013\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\tH\u0002J\u000e\u0010\u0014\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007J\u0010\u0010\u0016\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u0007H\u0002¨\u0006\u0018"}, d2 = {"Lcom/rajat/pdfviewer/util/CacheHelper;", "", "<init>", "()V", "handleCacheStrategy", "", "origin", "", "cacheDir", "Ljava/io/File;", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "newFileName", "maxCachedPdfs", "", "(Ljava/lang/String;Ljava/io/File;Lcom/rajat/pdfviewer/util/CacheStrategy;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "clearAllPreviousCache", "keepFileName", "enforceCacheLimit", "updateCacheAccessTime", "getCacheKey", "source", "sha256", "input", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class CacheHelper {
    public static final int $stable = 0;
    public static final CacheHelper INSTANCE = new CacheHelper();

    private CacheHelper() {
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.CacheHelper$handleCacheStrategy$2, reason: invalid class name */
    /* JADX INFO: compiled from: CacheHelper.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.CacheHelper$handleCacheStrategy$2", f = "CacheHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ File $cacheDir;
        final /* synthetic */ CacheStrategy $cacheStrategy;
        final /* synthetic */ int $maxCachedPdfs;
        final /* synthetic */ String $newFileName;
        final /* synthetic */ String $origin;
        int label;

        /* JADX INFO: renamed from: com.rajat.pdfviewer.util.CacheHelper$handleCacheStrategy$2$WhenMappings */
        /* JADX INFO: compiled from: CacheHelper.kt */
        @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[CacheStrategy.values().length];
                try {
                    iArr[CacheStrategy.MINIMIZE_CACHE.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[CacheStrategy.MAXIMIZE_PERFORMANCE.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[CacheStrategy.DISABLE_CACHE.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, CacheStrategy cacheStrategy, File file, String str2, int i, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$origin = str;
            this.$cacheStrategy = cacheStrategy;
            this.$cacheDir = file;
            this.$newFileName = str2;
            this.$maxCachedPdfs = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$origin, this.$cacheStrategy, this.$cacheDir, this.$newFileName, this.$maxCachedPdfs, continuation);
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
            Log.d("CacheHelper", "[" + this.$origin + "] Cache Strategy: " + this.$cacheStrategy + " | Directory: " + this.$cacheDir + " | File: " + this.$newFileName);
            int i = WhenMappings.$EnumSwitchMapping$0[this.$cacheStrategy.ordinal()];
            if (i == 1) {
                CacheHelper.INSTANCE.clearAllPreviousCache(this.$origin, this.$cacheDir, this.$newFileName);
            } else if (i == 2) {
                CacheHelper.INSTANCE.updateCacheAccessTime(this.$cacheDir);
                CacheHelper.INSTANCE.enforceCacheLimit(this.$origin, this.$cacheDir, this.$maxCachedPdfs);
            } else if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            return Unit.INSTANCE;
        }
    }

    public final Object handleCacheStrategy(String str, File file, CacheStrategy cacheStrategy, String str2, int i, Continuation<? super Unit> continuation) {
        Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, cacheStrategy, file, str2, i, null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void clearAllPreviousCache(String origin, File cacheDir, String keepFileName) {
        File[] fileArrListFiles;
        File parentFile = cacheDir.getParentFile();
        if (parentFile == null || (fileArrListFiles = parentFile.listFiles()) == null) {
            return;
        }
        for (File file : fileArrListFiles) {
            Log.d("CacheHelper", "From " + origin + " : Deleting old cached file: " + file.getAbsolutePath());
            if (!Intrinsics.areEqual(file.getName(), keepFileName)) {
                Intrinsics.checkNotNull(file);
                FilesKt.deleteRecursively(file);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void enforceCacheLimit(String origin, File cacheDir, int maxCachedPdfs) {
        File[] fileArrListFiles;
        Object obj;
        File parentFile = cacheDir.getParentFile();
        if (parentFile == null || (fileArrListFiles = parentFile.listFiles()) == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (File file : fileArrListFiles) {
            if (file.isDirectory()) {
                arrayList.add(file);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.size() >= Math.max(maxCachedPdfs, 1)) {
            Iterator it2 = arrayList2.iterator();
            if (it2.hasNext()) {
                Object next = it2.next();
                if (it2.hasNext()) {
                    long jLastModified = ((File) next).lastModified();
                    do {
                        Object next2 = it2.next();
                        long jLastModified2 = ((File) next2).lastModified();
                        if (jLastModified > jLastModified2) {
                            next = next2;
                            jLastModified = jLastModified2;
                        }
                    } while (it2.hasNext());
                }
                obj = next;
            } else {
                obj = null;
            }
            File file2 = (File) obj;
            if (file2 != null) {
                Log.d("CacheHelper", "[" + origin + "] Evicting old cached folder: " + file2.getAbsolutePath());
                FilesKt.deleteRecursively(file2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateCacheAccessTime(File cacheDir) {
        cacheDir.setLastModified(System.currentTimeMillis());
    }

    public final String getCacheKey(String source) throws NoSuchAlgorithmException {
        Intrinsics.checkNotNullParameter(source, "source");
        return (StringsKt.startsWith$default(source, HttpHost.DEFAULT_SCHEME_NAME, false, 2, (Object) null) ? "url_" : "file_") + sha256(source);
    }

    private final String sha256(String input) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance(MessageDigestAlgorithms.SHA_256);
        byte[] bytes = input.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        byte[] bArrDigest = messageDigest.digest(bytes);
        Intrinsics.checkNotNull(bArrDigest);
        return ArraysKt.joinToString$default(bArrDigest, (CharSequence) "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.rajat.pdfviewer.util.CacheHelper$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return CacheHelper.sha256$lambda$4(((Byte) obj).byteValue());
            }
        }, 30, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence sha256$lambda$4(byte b) {
        String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }
}
