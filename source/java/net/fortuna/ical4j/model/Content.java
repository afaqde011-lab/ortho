package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class Content implements Serializable {
    private static final long serialVersionUID = -2892694760294583989L;

    public static abstract class Factory implements Serializable {
        private final List<String> supportedNames;

        public Factory(String... strArr) {
            this.supportedNames = Arrays.asList(strArr);
        }

        public final boolean supports(String str) {
            return this.supportedNames.contains(str);
        }
    }

    public abstract String getName();

    public abstract String getValue();
}
