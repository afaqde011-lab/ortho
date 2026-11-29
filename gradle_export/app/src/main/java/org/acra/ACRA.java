package org.acra;

import android.app.Application;
import android.content.SharedPreferences;
import com.ibm.icu.impl.PatternTokenizer;
import java.io.IOException;
import org.acra.config.ACRAConfigurationException;
import org.acra.config.CoreConfiguration;
import org.acra.config.CoreConfigurationBuilder;
import org.acra.legacy.LegacyFileHandler;
import org.acra.log.ACRALog;
import org.acra.log.AndroidLogDelegate;
import org.acra.prefs.SharedPreferencesFactory;
import org.acra.reporter.ErrorReporterImpl;
import org.acra.util.StreamReader;
import org.acra.util.StubCreator;

/* JADX INFO: loaded from: classes6.dex */
public final class ACRA {
    private static final String ACRA_PRIVATE_PROCESS_NAME = ":acra";
    public static boolean DEV_LOGGING = false;
    public static final String LOG_TAG = "ACRA";
    public static final String PREF_ALWAYS_ACCEPT = "acra.alwaysaccept";
    public static final String PREF_DISABLE_ACRA = "acra.disable";
    public static final String PREF_ENABLE_ACRA = "acra.enable";
    public static final String PREF_ENABLE_DEVICE_ID = "acra.deviceid.enable";
    public static final String PREF_ENABLE_SYSTEM_LOGS = "acra.syslog.enable";
    public static final String PREF_LAST_VERSION_NR = "acra.lastVersionNr";
    public static final String PREF_USER_EMAIL_ADDRESS = "acra.user.email";
    public static ACRALog log = new AndroidLogDelegate();
    private static ErrorReporter errorReporterSingleton = StubCreator.createErrorReporterStub();

    private ACRA() {
    }

    public static void init(Application application) {
        init(application, new CoreConfigurationBuilder(application));
    }

    public static void init(Application application, CoreConfigurationBuilder coreConfigurationBuilder) {
        init(application, coreConfigurationBuilder, true);
    }

    public static void init(Application application, CoreConfigurationBuilder coreConfigurationBuilder, boolean z) {
        try {
            init(application, coreConfigurationBuilder.build(), z);
        } catch (ACRAConfigurationException e) {
            log.w(LOG_TAG, "Configuration Error - ACRA not started : " + e.getMessage());
        }
    }

    public static void init(Application application, CoreConfiguration coreConfiguration) {
        init(application, coreConfiguration, true);
    }

    public static void init(Application application, CoreConfiguration coreConfiguration, boolean z) {
        boolean zIsACRASenderServiceProcess = isACRASenderServiceProcess();
        if (zIsACRASenderServiceProcess && DEV_LOGGING) {
            log.d(LOG_TAG, "Not initialising ACRA to listen for uncaught Exceptions as this is the SendWorker process and we only send reports, we don't capture them to avoid infinite loops");
        }
        if (isInitialised()) {
            ACRALog aCRALog = log;
            String str = LOG_TAG;
            aCRALog.w(str, "ACRA#init called more than once. This might have unexpected side effects. Doing this outside of tests is discouraged.");
            if (DEV_LOGGING) {
                log.d(str, "Removing old ACRA config...");
            }
            ((ErrorReporterImpl) errorReporterSingleton).unregister();
            errorReporterSingleton = StubCreator.createErrorReporterStub();
        }
        if (coreConfiguration == null) {
            log.e(LOG_TAG, "ACRA#init called but no CoreConfiguration provided");
            return;
        }
        SharedPreferences sharedPreferencesCreate = new SharedPreferencesFactory(application, coreConfiguration).create();
        new LegacyFileHandler(application, sharedPreferencesCreate).updateToCurrentVersionIfNecessary();
        if (zIsACRASenderServiceProcess) {
            return;
        }
        boolean zShouldEnableACRA = SharedPreferencesFactory.shouldEnableACRA(sharedPreferencesCreate);
        ACRALog aCRALog2 = log;
        String str2 = LOG_TAG;
        StringBuilder sb = new StringBuilder("ACRA is ");
        sb.append(zShouldEnableACRA ? "enabled" : "disabled");
        sb.append(" for ");
        sb.append(application.getPackageName());
        sb.append(", initializing...");
        aCRALog2.i(str2, sb.toString());
        ErrorReporterImpl errorReporterImpl = new ErrorReporterImpl(application, coreConfiguration, zShouldEnableACRA, true, z);
        errorReporterSingleton = errorReporterImpl;
        sharedPreferencesCreate.registerOnSharedPreferenceChangeListener(errorReporterImpl);
    }

    public static boolean isInitialised() {
        return errorReporterSingleton instanceof ErrorReporterImpl;
    }

    public static boolean isACRASenderServiceProcess() {
        String currentProcessName = getCurrentProcessName();
        if (DEV_LOGGING) {
            log.d(LOG_TAG, "ACRA processName='" + currentProcessName + PatternTokenizer.SINGLE_QUOTE);
        }
        return currentProcessName != null && currentProcessName.endsWith(ACRA_PRIVATE_PROCESS_NAME);
    }

    private static String getCurrentProcessName() {
        try {
            return new StreamReader("/proc/self/cmdline").read().trim();
        } catch (IOException unused) {
            return null;
        }
    }

    public static ErrorReporter getErrorReporter() {
        return errorReporterSingleton;
    }

    public static void setLog(ACRALog aCRALog) {
        if (aCRALog == null) {
            throw new NullPointerException("ACRALog cannot be null");
        }
        log = aCRALog;
    }
}
