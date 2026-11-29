package org.acra.file;

import java.io.File;
import java.util.Comparator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class LastModifiedComparator implements Comparator<File> {
    @Override // java.util.Comparator
    public int compare(File file, File file2) {
        long jLastModified = file.lastModified();
        long jLastModified2 = file2.lastModified();
        if (jLastModified < jLastModified2) {
            return -1;
        }
        return jLastModified == jLastModified2 ? 0 : 1;
    }
}
