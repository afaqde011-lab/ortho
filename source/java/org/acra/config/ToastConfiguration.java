package org.acra.config;

import java.io.Serializable;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class ToastConfiguration implements Serializable, Configuration {
    private final boolean enabled;
    private final int length;
    private final String text;

    public ToastConfiguration(ToastConfigurationBuilderImpl toastConfigurationBuilderImpl) {
        this.enabled = toastConfigurationBuilderImpl.enabled();
        this.text = toastConfigurationBuilderImpl.text();
        this.length = toastConfigurationBuilderImpl.length();
    }

    @Override // org.acra.config.Configuration
    public boolean enabled() {
        return this.enabled;
    }

    public int length() {
        return this.length;
    }

    public String text() {
        return this.text;
    }
}
