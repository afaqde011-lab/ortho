package com.lazygeniouz.dfc.extension;

import com.lazygeniouz.dfc.file.DocumentFileCompat;
import com.lazygeniouz.dfc.file.SerializedFile;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: Extension.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\"\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u001e\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u001a\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\b\u0012\u0004\u0012\u00020\u00010\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u001a\u0010\u0005\u001a\u0004\u0018\u00010\u0001*\b\u0012\u0004\u0012\u00020\u00010\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a \u0010\u0006\u001a\u0012\u0012\u0004\u0012\u00020\b0\u0007j\b\u0012\u0004\u0012\u00020\b`\t*\b\u0012\u0004\u0012\u00020\u00010\u0002¨\u0006\n"}, d2 = {"findFile", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "", "name", "", "findFileThatContainsUri", "toSerializedList", "Ljava/util/ArrayList;", "Lcom/lazygeniouz/dfc/file/SerializedFile;", "Lkotlin/collections/ArrayList;", "dfc_release"}, k = 2, mv = {1, 7, 1}, xi = 48)
public final class ExtensionKt {
    public static final DocumentFileCompat findFile(Collection<? extends DocumentFileCompat> collection, String name) {
        Object next;
        Intrinsics.checkNotNullParameter(collection, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        Iterator<T> it2 = collection.iterator();
        while (it2.hasNext()) {
            next = it2.next();
            DocumentFileCompat documentFileCompat = (DocumentFileCompat) next;
            if (documentFileCompat.getName().length() > 0 && Intrinsics.areEqual(documentFileCompat.getName(), name)) {
                return (DocumentFileCompat) next;
            }
        }
        next = null;
        return (DocumentFileCompat) next;
    }

    public static final DocumentFileCompat findFileThatContainsUri(Collection<? extends DocumentFileCompat> collection, String name) {
        Object obj;
        Intrinsics.checkNotNullParameter(collection, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        Iterator<T> it2 = collection.iterator();
        while (true) {
            obj = null;
            if (!it2.hasNext()) {
                break;
            }
            Object next = it2.next();
            DocumentFileCompat documentFileCompat = (DocumentFileCompat) next;
            if (documentFileCompat.getPath().length() > 0 && StringsKt.contains$default((CharSequence) documentFileCompat.getPath(), (CharSequence) name, false, 2, (Object) null)) {
                obj = next;
                break;
            }
        }
        return (DocumentFileCompat) obj;
    }

    public static final ArrayList<SerializedFile> toSerializedList(Collection<? extends DocumentFileCompat> collection) {
        Intrinsics.checkNotNullParameter(collection, "<this>");
        ArrayList<SerializedFile> arrayList = new ArrayList<>();
        Iterator<T> it2 = collection.iterator();
        while (it2.hasNext()) {
            arrayList.add(((DocumentFileCompat) it2.next()).serialize());
        }
        return arrayList;
    }
}
