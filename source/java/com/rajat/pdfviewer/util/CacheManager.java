package com.rajat.pdfviewer.util;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.LruCache;
import java.io.File;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.IntCompanionObject;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;

/* JADX INFO: compiled from: CacheManager.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0007\u0018\u0000  2\u00020\u0001:\u0001 B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\u000e\u0010\u0010\u001a\u00020\u0011H\u0086@¢\u0006\u0002\u0010\u0012J\u0014\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bH\u0002J\u0018\u0010\u0014\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0015\u001a\u00020\fH\u0086@¢\u0006\u0002\u0010\u0016J\u0012\u0010\u0017\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0015\u001a\u00020\fH\u0002J\u001e\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\f2\u0006\u0010\u0019\u001a\u00020\rH\u0086@¢\u0006\u0002\u0010\u001aJ&\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001c2\u0006\u0010\u0015\u001a\u00020\f2\u0006\u0010\u0019\u001a\u00020\rH\u0082@¢\u0006\u0004\b\u001e\u0010\u001aJ\u0016\u0010\u001f\u001a\u00020\u001d2\u0006\u0010\u0015\u001a\u00020\fH\u0086@¢\u0006\u0002\u0010\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"Lcom/rajat/pdfviewer/util/CacheManager;", "", "context", "Landroid/content/Context;", "currentOpenedFileName", "", "cacheStrategy", "Lcom/rajat/pdfviewer/util/CacheStrategy;", "<init>", "(Landroid/content/Context;Ljava/lang/String;Lcom/rajat/pdfviewer/util/CacheStrategy;)V", "memoryCache", "Landroid/util/LruCache;", "", "Landroid/graphics/Bitmap;", "cacheDir", "Ljava/io/File;", "initialize", "", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "createMemoryCache", "getBitmapFromCache", "pageNo", "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "decodeBitmapFromDiskCache", "addBitmapToCache", "bitmap", "(ILandroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "writeBitmapToCache", "Lkotlin/Result;", "", "writeBitmapToCache-0E7RQCE", "pageExistsInCache", "Companion", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class CacheManager {
    public static final String CACHE_PATH = "___pdf___cache___";
    private File cacheDir;
    private final CacheStrategy cacheStrategy;
    private final Context context;
    private final String currentOpenedFileName;
    private final LruCache<Integer, Bitmap> memoryCache;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: compiled from: CacheManager.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0086@¢\u0006\u0002\u0010\nR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u000b"}, d2 = {"Lcom/rajat/pdfviewer/util/CacheManager$Companion;", "", "<init>", "()V", "CACHE_PATH", "", "clearCacheDir", "", "context", "Landroid/content/Context;", "(Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final Object clearCacheDir(Context context, Continuation<? super Unit> continuation) {
            Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new CacheManager$Companion$clearCacheDir$2(context, null), continuation);
            return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.CacheManager$addBitmapToCache$1, reason: invalid class name */
    /* JADX INFO: compiled from: CacheManager.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.CacheManager", f = "CacheManager.kt", i = {}, l = {66}, m = "addBitmapToCache", n = {}, s = {})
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
            return CacheManager.this.addBitmapToCache(0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.CacheManager$getBitmapFromCache$2, reason: invalid class name */
    /* JADX INFO: compiled from: CacheManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Landroid/graphics/Bitmap;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.CacheManager$getBitmapFromCache$2", f = "CacheManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Bitmap>, Object> {
        final /* synthetic */ int $pageNo;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(int i, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$pageNo = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return CacheManager.this.new AnonymousClass2(this.$pageNo, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Bitmap> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Bitmap bitmapDecodeBitmapFromDiskCache;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Bitmap bitmap = (Bitmap) CacheManager.this.memoryCache.get(Boxing.boxInt(this.$pageNo));
            if (bitmap != null) {
                return bitmap;
            }
            if (CacheManager.this.cacheStrategy == CacheStrategy.DISABLE_CACHE || (bitmapDecodeBitmapFromDiskCache = CacheManager.this.decodeBitmapFromDiskCache(this.$pageNo)) == null) {
                return null;
            }
            CacheManager.this.memoryCache.put(Boxing.boxInt(this.$pageNo), bitmapDecodeBitmapFromDiskCache);
            return bitmapDecodeBitmapFromDiskCache;
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.CacheManager$initialize$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CacheManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.CacheManager$initialize$2", f = "CacheManager.kt", i = {}, l = {32}, m = "invokeSuspend", n = {}, s = {})
    static final class C00322 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C00322(Continuation<? super C00322> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return CacheManager.this.new C00322(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00322) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                if (CacheManager.this.cacheStrategy == CacheStrategy.DISABLE_CACHE) {
                    return Unit.INSTANCE;
                }
                CacheManager.this.cacheDir = new File(CacheManager.this.context.getCacheDir(), "___pdf___cache___/" + CacheManager.this.currentOpenedFileName);
                if (!CacheManager.this.cacheDir.exists()) {
                    CacheManager.this.cacheDir.mkdirs();
                }
                this.label = 1;
                if (CacheHelper.INSTANCE.handleCacheStrategy("CacheManager", CacheManager.this.cacheDir, CacheManager.this.cacheStrategy, CacheManager.this.currentOpenedFileName, 5, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.rajat.pdfviewer.util.CacheManager$pageExistsInCache$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: CacheManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "com.rajat.pdfviewer.util.CacheManager$pageExistsInCache$2", f = "CacheManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00332 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ int $pageNo;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00332(int i, Continuation<? super C00332> continuation) {
            super(2, continuation);
            this.$pageNo = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return CacheManager.this.new C00332(this.$pageNo, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C00332) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return CacheManager.this.cacheStrategy == CacheStrategy.DISABLE_CACHE ? Boxing.boxBoolean(false) : Boxing.boxBoolean(new File(CacheManager.this.cacheDir, FileUtils.cachedFileNameWithFormat$default(FileUtils.INSTANCE, Boxing.boxInt(this.$pageNo), null, 2, null)).exists());
        }
    }

    public CacheManager(Context context, String currentOpenedFileName, CacheStrategy cacheStrategy) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(currentOpenedFileName, "currentOpenedFileName");
        Intrinsics.checkNotNullParameter(cacheStrategy, "cacheStrategy");
        this.context = context;
        this.currentOpenedFileName = currentOpenedFileName;
        this.cacheStrategy = cacheStrategy;
        this.memoryCache = createMemoryCache();
        this.cacheDir = new File(context.getCacheDir(), "___pdf___cache___/" + currentOpenedFileName);
    }

    public /* synthetic */ CacheManager(Context context, String str, CacheStrategy cacheStrategy, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, str, (i & 4) != 0 ? CacheStrategy.MAXIMIZE_PERFORMANCE : cacheStrategy);
    }

    private final LruCache<Integer, Bitmap> createMemoryCache() {
        return new LruCache<Integer, Bitmap>(((int) (Runtime.getRuntime().maxMemory() / ((long) LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY))) / 6) { // from class: com.rajat.pdfviewer.util.CacheManager.createMemoryCache.1
            protected int sizeOf(int key, Bitmap value) {
                Intrinsics.checkNotNullParameter(value, "value");
                return value.getByteCount() / LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY;
            }

            @Override // android.util.LruCache
            public /* bridge */ /* synthetic */ int sizeOf(Integer num, Bitmap bitmap) {
                return sizeOf(num.intValue(), bitmap);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Bitmap decodeBitmapFromDiskCache(int pageNo) {
        File file = new File(this.cacheDir, FileUtils.cachedFileNameWithFormat$default(FileUtils.INSTANCE, Integer.valueOf(pageNo), null, 2, null));
        if (file.exists()) {
            return BitmapFactory.decodeFile(file.getAbsolutePath());
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX INFO: renamed from: writeBitmapToCache-0E7RQCE, reason: not valid java name */
    public final Object m74writeBitmapToCache0E7RQCE(int i, Bitmap bitmap, Continuation<? super Result<Boolean>> continuation) {
        CacheManager$writeBitmapToCache$1 cacheManager$writeBitmapToCache$1;
        if (continuation instanceof CacheManager$writeBitmapToCache$1) {
            cacheManager$writeBitmapToCache$1 = (CacheManager$writeBitmapToCache$1) continuation;
            if ((cacheManager$writeBitmapToCache$1.label & IntCompanionObject.MIN_VALUE) != 0) {
                cacheManager$writeBitmapToCache$1.label -= IntCompanionObject.MIN_VALUE;
            } else {
                cacheManager$writeBitmapToCache$1 = new CacheManager$writeBitmapToCache$1(this, continuation);
            }
        } else {
            cacheManager$writeBitmapToCache$1 = new CacheManager$writeBitmapToCache$1(this, continuation);
        }
        Object objWithContext = cacheManager$writeBitmapToCache$1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = cacheManager$writeBitmapToCache$1.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(objWithContext);
            CoroutineDispatcher io2 = Dispatchers.getIO();
            CacheManager$writeBitmapToCache$2 cacheManager$writeBitmapToCache$2 = new CacheManager$writeBitmapToCache$2(this, i, bitmap, null);
            cacheManager$writeBitmapToCache$1.label = 1;
            objWithContext = BuildersKt.withContext(io2, cacheManager$writeBitmapToCache$2, cacheManager$writeBitmapToCache$1);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objWithContext);
        }
        return ((Result) objWithContext).getValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object addBitmapToCache(int i, Bitmap bitmap, Continuation<? super Unit> continuation) {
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = anonymousClass1.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            this.memoryCache.put(Boxing.boxInt(i), bitmap);
            if (this.cacheStrategy == CacheStrategy.DISABLE_CACHE) {
                return Unit.INSTANCE;
            }
            anonymousClass1.label = 1;
            if (m74writeBitmapToCache0E7RQCE(i, bitmap, anonymousClass1) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ((Result) obj).getValue();
        }
        return Unit.INSTANCE;
    }

    public final Object getBitmapFromCache(int i, Continuation<? super Bitmap> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(i, null), continuation);
    }

    public final Object initialize(Continuation<? super Unit> continuation) {
        Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C00322(null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : Unit.INSTANCE;
    }

    public final Object pageExistsInCache(int i, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00332(i, null), continuation);
    }
}
