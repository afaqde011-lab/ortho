package net.fortuna.ical4j.model;

import net.fortuna.ical4j.util.CompatibilityHints;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class AbstractContentBuilder {
    protected boolean allowIllegalNames() {
        return CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_PARSING);
    }

    protected boolean isExperimentalName(String str) {
        return str.startsWith("X-") && str.length() > 2;
    }
}
