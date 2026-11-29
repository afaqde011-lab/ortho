package org.acra.plugins;

import org.acra.config.CoreConfiguration;

/* JADX INFO: loaded from: classes6.dex */
public interface Plugin {

    /* JADX INFO: renamed from: org.acra.plugins.Plugin$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static boolean $default$enabled(Plugin _this, CoreConfiguration coreConfiguration) {
            return true;
        }
    }

    boolean enabled(CoreConfiguration coreConfiguration);
}
