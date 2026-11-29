package org.acra.sender;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import org.acra.ACRA;
import org.acra.config.CoreConfiguration;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class LegacySenderService extends Service {
    public static final String EXTRA_ACRA_CONFIG = "acraConfig";
    public static final String EXTRA_ONLY_SEND_SILENT_REPORTS = "onlySendSilentReports";

    /* JADX INFO: renamed from: lambda$onStartCommand$0$org-acra-sender-LegacySenderService, reason: not valid java name */
    /* synthetic */ void m209lambda$onStartCommand$0$orgacrasenderLegacySenderService(CoreConfiguration coreConfiguration, boolean z) {
        new SendingConductor(this, coreConfiguration).sendReports(z, false);
        stopSelf();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (!intent.hasExtra(EXTRA_ACRA_CONFIG)) {
            if (!ACRA.DEV_LOGGING) {
                return 3;
            }
            ACRA.log.d(ACRA.LOG_TAG, "SenderService was started but no valid intent was delivered, will now quit");
            return 3;
        }
        final boolean booleanExtra = intent.getBooleanExtra(EXTRA_ONLY_SEND_SILENT_REPORTS, false);
        final CoreConfiguration coreConfiguration = (CoreConfiguration) intent.getSerializableExtra(EXTRA_ACRA_CONFIG);
        if (coreConfiguration == null) {
            return 3;
        }
        new Thread(new Runnable() { // from class: org.acra.sender.LegacySenderService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m209lambda$onStartCommand$0$orgacrasenderLegacySenderService(coreConfiguration, booleanExtra);
            }
        }).start();
        return 3;
    }
}
