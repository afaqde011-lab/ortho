package net.fortuna.ical4j.validate;

import java.io.Serializable;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ValidationRule implements Serializable {
    private final List<String> instances;
    private final boolean relaxedModeSupported;
    private final ValidationType type;

    public enum ValidationType {
        None,
        One,
        OneOrLess,
        OneOrMore
    }

    public ValidationRule(ValidationType validationType, boolean z, String... strArr) {
        this.type = validationType;
        this.instances = Arrays.asList(strArr);
        this.relaxedModeSupported = z;
    }

    public ValidationRule(ValidationType validationType, String... strArr) {
        this(validationType, false, strArr);
    }

    public List<String> getInstances() {
        return this.instances;
    }

    public ValidationType getType() {
        return this.type;
    }

    public boolean isRelaxedModeSupported() {
        return this.relaxedModeSupported;
    }
}
