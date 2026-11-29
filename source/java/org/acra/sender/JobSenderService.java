package org.acra.sender;

import android.app.job.JobParameters;
import android.app.job.JobService;
import android.os.PersistableBundle;
import org.acra.config.CoreConfiguration;
import org.acra.util.IOUtils;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class JobSenderService extends JobService {
    /* JADX INFO: renamed from: lambda$onStartJob$0$org-acra-sender-JobSenderService, reason: not valid java name */
    /* synthetic */ void m208lambda$onStartJob$0$orgacrasenderJobSenderService(CoreConfiguration coreConfiguration, boolean z, JobParameters jobParameters) {
        new SendingConductor(this, coreConfiguration).sendReports(z, false);
        jobFinished(jobParameters, false);
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        PersistableBundle extras = jobParameters.getExtras();
        final CoreConfiguration coreConfiguration = (CoreConfiguration) IOUtils.deserialize(CoreConfiguration.class, extras.getString(LegacySenderService.EXTRA_ACRA_CONFIG));
        final boolean z = extras.getBoolean(LegacySenderService.EXTRA_ONLY_SEND_SILENT_REPORTS);
        if (coreConfiguration == null) {
            return true;
        }
        new Thread(new Runnable() { // from class: org.acra.sender.JobSenderService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m208lambda$onStartJob$0$orgacrasenderJobSenderService(coreConfiguration, z, jobParameters);
            }
        }).start();
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return true;
    }
}
