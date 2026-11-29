package com.lazygeniouz.dfc.controller;

import android.content.Context;
import android.net.Uri;
import android.provider.DocumentsContract;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import com.lazygeniouz.dfc.resolver.ResolverCompat;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.io.ConstantsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DocumentController.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010 \n\u0002\b\u0004\b\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\r\u0010\u000f\u001a\u00020\u0010H\u0000¢\u0006\u0002\b\u0011J\r\u0010\u0012\u001a\u00020\u0010H\u0000¢\u0006\u0002\b\u0013J\u001f\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0017H\u0000¢\u0006\u0002\b\u0019J\r\u0010\u001a\u001a\u00020\u0010H\u0000¢\u0006\u0002\b\u001bJ\r\u0010\u001c\u001a\u00020\u0010H\u0000¢\u0006\u0002\b\u001dJ\r\u0010\u001e\u001a\u00020\u0010H\u0000¢\u0006\u0002\b\u001fJ\r\u0010 \u001a\u00020\u0010H\u0000¢\u0006\u0002\b!J\r\u0010\"\u001a\u00020\u0010H\u0000¢\u0006\u0002\b#J\u0013\u0010$\u001a\b\u0012\u0004\u0012\u00020\u00050%H\u0000¢\u0006\u0002\b&J\u0015\u0010'\u001a\u00020\u00102\u0006\u0010\u0018\u001a\u00020\u0017H\u0000¢\u0006\u0002\b(R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082D¢\u0006\u0002\n\u0000R\u001b\u0010\t\u001a\u00020\n8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\r\u0010\u000e\u001a\u0004\b\u000b\u0010\f¨\u0006)"}, d2 = {"Lcom/lazygeniouz/dfc/controller/DocumentController;", "", "context", "Landroid/content/Context;", "fileCompat", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "(Landroid/content/Context;Lcom/lazygeniouz/dfc/file/DocumentFileCompat;)V", "flagVirtualDocument", "", "resolverCompat", "Lcom/lazygeniouz/dfc/resolver/ResolverCompat;", "getResolverCompat", "()Lcom/lazygeniouz/dfc/resolver/ResolverCompat;", "resolverCompat$delegate", "Lkotlin/Lazy;", "canRead", "", "canRead$dfc_release", "canWrite", "canWrite$dfc_release", "createFile", "Landroid/net/Uri;", "mimeType", "", "name", "createFile$dfc_release", "delete", "delete$dfc_release", "exists", "exists$dfc_release", "isDirectory", "isDirectory$dfc_release", "isFile", "isFile$dfc_release", "isVirtual", "isVirtual$dfc_release", "listFiles", "", "listFiles$dfc_release", "renameTo", "renameTo$dfc_release", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
public final class DocumentController {
    private final Context context;
    private final DocumentFileCompat fileCompat;
    private final int flagVirtualDocument;

    /* JADX INFO: renamed from: resolverCompat$delegate, reason: from kotlin metadata */
    private final Lazy resolverCompat;

    public DocumentController(Context context, DocumentFileCompat fileCompat) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(fileCompat, "fileCompat");
        this.context = context;
        this.fileCompat = fileCompat;
        this.flagVirtualDocument = ConstantsKt.MINIMUM_BLOCK_SIZE;
        this.resolverCompat = LazyKt.lazy(new Function0<ResolverCompat>() { // from class: com.lazygeniouz.dfc.controller.DocumentController$resolverCompat$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ResolverCompat invoke() {
                return new ResolverCompat(this.this$0.context, this.this$0.fileCompat.getUri());
            }
        });
    }

    private final ResolverCompat getResolverCompat() {
        return (ResolverCompat) this.resolverCompat.getValue();
    }

    public final boolean canRead$dfc_release() {
        return this.context.checkCallingOrSelfUriPermission(this.fileCompat.getUri(), 1) == 0 && this.fileCompat.getDocumentMimeType().length() != 0;
    }

    public final boolean canWrite$dfc_release() {
        if (this.context.checkCallingOrSelfUriPermission(this.fileCompat.getUri(), 2) != 0 || this.fileCompat.getDocumentMimeType().length() == 0) {
            return false;
        }
        if ((this.fileCompat.getDocumentFlags() & 4) != 0) {
            return true;
        }
        if (!Intrinsics.areEqual("vnd.android.document/directory", this.fileCompat.getDocumentMimeType()) || (this.fileCompat.getDocumentFlags() & 8) == 0) {
            return this.fileCompat.getDocumentMimeType().length() > 0 && (this.fileCompat.getDocumentFlags() & 2) != 0;
        }
        return true;
    }

    public final Uri createFile$dfc_release(String mimeType, String name) {
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        Intrinsics.checkNotNullParameter(name, "name");
        return getResolverCompat().createFile$dfc_release(mimeType, name);
    }

    public final boolean delete$dfc_release() {
        return getResolverCompat().deleteDocument$dfc_release();
    }

    public final boolean exists$dfc_release() {
        return getResolverCompat().exists$dfc_release();
    }

    public final boolean isDirectory$dfc_release() {
        return Intrinsics.areEqual("vnd.android.document/directory", this.fileCompat.getDocumentMimeType()) || getResolverCompat().isTreeUri$dfc_release();
    }

    public final boolean isFile$dfc_release() {
        return (Intrinsics.areEqual("vnd.android.document/directory", this.fileCompat.getDocumentMimeType()) || this.fileCompat.getDocumentMimeType().length() == 0) ? false : true;
    }

    public final boolean isVirtual$dfc_release() {
        return DocumentsContract.isDocumentUri(this.context, this.fileCompat.getUri()) && (this.fileCompat.getDocumentFlags() & this.flagVirtualDocument) != 0;
    }

    public final List<DocumentFileCompat> listFiles$dfc_release() {
        if (isDirectory$dfc_release()) {
            return getResolverCompat().queryForFileCompat$dfc_release();
        }
        throw new UnsupportedOperationException("Selected document is not a Directory.");
    }

    public final boolean renameTo$dfc_release(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        return getResolverCompat().renameTo$dfc_release(name);
    }
}
