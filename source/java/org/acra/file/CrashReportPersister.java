package org.acra.file;

import java.io.File;
import java.io.IOException;
import org.acra.data.CrashReportData;
import org.acra.util.IOUtils;
import org.acra.util.StreamReader;
import org.json.JSONException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class CrashReportPersister {
    public CrashReportData load(File file) throws JSONException, IOException {
        return new CrashReportData(new StreamReader(file).read());
    }

    public void store(CrashReportData crashReportData, File file) throws JSONException, IOException {
        IOUtils.writeStringToFile(file, crashReportData.toJSON());
    }
}
