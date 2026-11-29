package org.acra.startup;

import android.content.Context;
import java.util.List;
import org.acra.config.CoreConfiguration;
import org.acra.plugins.Plugin;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface StartupProcessor extends Plugin {
    void processReports(Context context, CoreConfiguration coreConfiguration, List<Report> list);
}
