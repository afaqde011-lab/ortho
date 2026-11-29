package com.ibm.icu.message2;

import com.ibm.icu.text.FormattedValue;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Deprecated
public class FormattedPlaceholder {
    private final Directionality directionality;
    private final FormattedValue formattedValue;
    private final Object inputValue;
    private final boolean isolate;

    @Deprecated
    public FormattedPlaceholder(Object obj, FormattedValue formattedValue) {
        this(obj, formattedValue, Directionality.LTR, false);
    }

    @Deprecated
    public FormattedPlaceholder(Object obj, FormattedValue formattedValue, Directionality directionality, boolean z) {
        if (formattedValue == null) {
            throw new IllegalAccessError("Should not try to wrap a null formatted value");
        }
        this.inputValue = obj;
        this.formattedValue = formattedValue;
        this.directionality = directionality;
        this.isolate = z;
    }

    @Deprecated
    public Directionality getDirectionality() {
        return this.directionality;
    }

    @Deprecated
    public FormattedValue getFormattedValue() {
        return this.formattedValue;
    }

    @Deprecated
    public Object getInput() {
        return this.inputValue;
    }

    @Deprecated
    public boolean getIsolate() {
        return this.isolate;
    }

    @Deprecated
    public String toString() {
        return this.formattedValue.toString();
    }
}
