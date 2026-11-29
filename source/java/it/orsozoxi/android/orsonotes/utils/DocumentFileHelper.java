package it.orsozoxi.android.orsonotes.utils;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.io.CloseableKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import org.apache.commons.io.IOUtils;

/* JADX INFO: compiled from: DocumentFileHelper.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\u0018\u0000 \u00022\u00020\u0001:\u0001\u0002¨\u0006\u0003"}, d2 = {"Lit/orsozoxi/android/orsonotes/utils/DocumentFileHelper;", "", "Companion", "omniNotes_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public abstract class DocumentFileHelper {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    /* JADX INFO: compiled from: DocumentFileHelper.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001f\u0010\t\u001a\u00020\b2\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006H\u0007¢\u0006\u0004\b\t\u0010\nJ)\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u00062\b\u0010\r\u001a\u0004\u0018\u00010\fH\u0007¢\u0006\u0004\b\u000f\u0010\u0010J)\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u00042\b\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\r\u001a\u00020\u0006H\u0007¢\u0006\u0004\b\u000f\u0010\u0011J)\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u00062\b\u0010\u0012\u001a\u0004\u0018\u00010\bH\u0007¢\u0006\u0004\b\u0014\u0010\u0015¨\u0006\u0016"}, d2 = {"Lit/orsozoxi/android/orsonotes/utils/DocumentFileHelper$Companion;", "", "<init>", "()V", "Landroid/content/Context;", "context", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "documentFile", "", "readContent", "(Landroid/content/Context;Lcom/lazygeniouz/dfc/file/DocumentFileCompat;)Ljava/lang/String;", "file", "Ljava/io/File;", "destination", "", "copyFileTo", "(Landroid/content/Context;Lcom/lazygeniouz/dfc/file/DocumentFileCompat;Ljava/io/File;)Z", "(Landroid/content/Context;Ljava/io/File;Lcom/lazygeniouz/dfc/file/DocumentFileCompat;)Z", DbHelper.KEY_CONTENT, "", "write", "(Landroid/content/Context;Lcom/lazygeniouz/dfc/file/DocumentFileCompat;Ljava/lang/String;)V", "omniNotes_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        @JvmStatic
        public final boolean copyFileTo(Context context, DocumentFileCompat file, File destination) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(file, "file");
            ContentResolver contentResolver = context.getContentResolver();
            try {
                InputStream inputStreamOpenInputStream = contentResolver.openInputStream(file.getUri());
                try {
                    OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(Uri.fromFile(destination));
                    try {
                        IOUtils.copy(inputStreamOpenInputStream, outputStreamOpenOutputStream);
                        CloseableKt.closeFinally(outputStreamOpenOutputStream, null);
                        CloseableKt.closeFinally(inputStreamOpenInputStream, null);
                        return true;
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(outputStreamOpenOutputStream, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        CloseableKt.closeFinally(inputStreamOpenInputStream, th3);
                        throw th4;
                    }
                }
            } catch (IOException unused) {
                return false;
            }
        }

        @JvmStatic
        public final boolean copyFileTo(Context context, File file, DocumentFileCompat destination) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(destination, "destination");
            ContentResolver contentResolver = context.getContentResolver();
            try {
                InputStream inputStreamOpenInputStream = contentResolver.openInputStream(Uri.fromFile(file));
                try {
                    OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(destination.getUri());
                    try {
                        IOUtils.copy(inputStreamOpenInputStream, outputStreamOpenOutputStream);
                        CloseableKt.closeFinally(outputStreamOpenOutputStream, null);
                        CloseableKt.closeFinally(inputStreamOpenInputStream, null);
                        return true;
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(outputStreamOpenOutputStream, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        CloseableKt.closeFinally(inputStreamOpenInputStream, th3);
                        throw th4;
                    }
                }
            } catch (IOException unused) {
                return false;
            }
        }

        @JvmStatic
        public final String readContent(Context context, DocumentFileCompat documentFile) throws IOException {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(documentFile, "documentFile");
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(documentFile.getUri());
            try {
                String string = IOUtils.toString(inputStreamOpenInputStream);
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                CloseableKt.closeFinally(inputStreamOpenInputStream, null);
                return string;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(inputStreamOpenInputStream, th);
                    throw th2;
                }
            }
        }

        @JvmStatic
        public final void write(Context context, DocumentFileCompat file, String content) throws IOException {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(file, "file");
            OutputStream outputStreamOpenOutputStream = context.getContentResolver().openOutputStream(file.getUri());
            try {
                IOUtils.write(content, outputStreamOpenOutputStream);
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(outputStreamOpenOutputStream, null);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(outputStreamOpenOutputStream, th);
                    throw th2;
                }
            }
        }
    }

    @JvmStatic
    public static final boolean copyFileTo(Context context, DocumentFileCompat documentFileCompat, File file) {
        return INSTANCE.copyFileTo(context, documentFileCompat, file);
    }

    @JvmStatic
    public static final boolean copyFileTo(Context context, File file, DocumentFileCompat documentFileCompat) {
        return INSTANCE.copyFileTo(context, file, documentFileCompat);
    }

    @JvmStatic
    public static final String readContent(Context context, DocumentFileCompat documentFileCompat) {
        return INSTANCE.readContent(context, documentFileCompat);
    }

    @JvmStatic
    public static final void write(Context context, DocumentFileCompat documentFileCompat, String str) throws IOException {
        INSTANCE.write(context, documentFileCompat, str);
    }
}
