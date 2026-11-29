package com.sun.mail.pop3;

import java.io.File;
import java.io.IOException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
class TempFile {
    private File file;
    private WritableSharedFile sf;

    public TempFile(File file) throws IOException {
        File fileCreateTempFile = File.createTempFile("pop3.", ".mbox", file);
        this.file = fileCreateTempFile;
        fileCreateTempFile.deleteOnExit();
        this.sf = new WritableSharedFile(this.file);
    }

    public void close() {
        try {
            this.sf.close();
        } catch (IOException unused) {
        }
        this.file.delete();
    }

    protected void finalize() throws Throwable {
        try {
            close();
        } finally {
            super.finalize();
        }
    }

    public AppendStream getAppendStream() throws IOException {
        return this.sf.getAppendStream();
    }
}
