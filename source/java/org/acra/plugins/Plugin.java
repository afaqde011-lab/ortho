package org.acra.plugins;

import org.acra.config.CoreConfiguration;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface Plugin {

    /* JADX INFO: renamed from: org.acra.plugins.Plugin$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static boolean $default$enabled(Plugin plugin, CoreConfiguration coreConfiguration) {
            return true;
        }
    }

    boolean enabled(CoreConfiguration coreConfiguration);
}
