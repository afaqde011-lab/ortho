package org.acra.plugins;

import java.io.Serializable;
import java.util.List;
import org.acra.config.CoreConfiguration;

/* JADX INFO: loaded from: classes6.dex */
public interface PluginLoader extends Serializable {
    <T extends Plugin> List<T> load(Class<T> cls);

    <T extends Plugin> List<T> loadEnabled(CoreConfiguration coreConfiguration, Class<T> cls);
}
