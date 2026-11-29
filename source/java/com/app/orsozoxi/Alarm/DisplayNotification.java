package com.app.orsozoxi.Alarm;

import android.app.job.JobParameters;
import android.app.job.JobService;
import android.content.Intent;
import android.os.Build;
import com.app.orsozoxi.Alarm.Services.FlyBitchJobService;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class DisplayNotification extends JobService {
    @Override // android.app.job.JobService
    public boolean onStartJob(JobParameters jobParameters) {
        if (jobParameters.getExtras() != null && jobParameters.getExtras().containsKey("alarm") && (Build.VERSION.SDK_INT < 34 || !"Xiaomi".equalsIgnoreCase(Build.MANUFACTURER))) {
            Intent intent = new Intent();
            intent.putExtra("alarm", jobParameters.getExtras().getString("alarm"));
            FlyBitchJobService.enqueueWork(this, intent);
        }
        jobFinished(jobParameters, false);
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return false;
    }
}
