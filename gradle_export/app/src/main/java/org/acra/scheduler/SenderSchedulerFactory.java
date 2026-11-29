package org.acra.scheduler;

import android.content.Context;
import org.acra.config.CoreConfiguration;
import org.acra.plugins.Plugin;

/* JADX INFO: loaded from: classes6.dex */
public interface SenderSchedulerFactory extends Plugin {
    SenderScheduler create(Context context, CoreConfiguration coreConfiguration);
}
