package org.acra.config;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class BaseHttpConfigurationBuilder {
    private final Map<String, String> httpHeaders = new HashMap();

    BaseHttpConfigurationBuilder() {
    }

    Map<String, String> httpHeaders() {
        return this.httpHeaders;
    }

    public void setHttpHeaders(Map<String, String> map) {
        this.httpHeaders.clear();
        this.httpHeaders.putAll(map);
    }
}
