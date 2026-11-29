package com.ibm.icu.text;

import com.ibm.icu.impl.personname.PersonNameFormatterImpl;
import java.util.Locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class PersonNameFormatter {
    private final PersonNameFormatterImpl impl;

    public static class Builder {
        private DisplayOrder displayOrder;
        private Formality formality;
        private Length length;
        private Locale locale;
        private boolean surnameAllCaps;
        private Usage usage;

        private Builder() {
            this.locale = Locale.getDefault();
            this.length = Length.DEFAULT;
            this.usage = Usage.REFERRING;
            this.formality = Formality.DEFAULT;
            this.displayOrder = DisplayOrder.DEFAULT;
            this.surnameAllCaps = false;
        }

        public PersonNameFormatter build() {
            return new PersonNameFormatter(this.locale, this.length, this.usage, this.formality, this.displayOrder, this.surnameAllCaps);
        }

        public Builder setDisplayOrder(DisplayOrder displayOrder) {
            this.displayOrder = displayOrder;
            return this;
        }

        public Builder setFormality(Formality formality) {
            this.formality = formality;
            return this;
        }

        public Builder setLength(Length length) {
            this.length = length;
            return this;
        }

        public Builder setLocale(Locale locale) {
            if (locale != null) {
                this.locale = locale;
            }
            return this;
        }

        public Builder setSurnameAllCaps(boolean z) {
            this.surnameAllCaps = z;
            return this;
        }

        public Builder setUsage(Usage usage) {
            this.usage = usage;
            return this;
        }
    }

    public enum DisplayOrder {
        DEFAULT,
        SORTING,
        FORCE_GIVEN_FIRST,
        FORCE_SURNAME_FIRST
    }

    public enum Formality {
        FORMAL,
        INFORMAL,
        DEFAULT
    }

    public enum Length {
        LONG,
        MEDIUM,
        SHORT,
        DEFAULT
    }

    public enum Usage {
        ADDRESSING,
        REFERRING,
        MONOGRAM
    }

    private PersonNameFormatter(Locale locale, Length length, Usage usage, Formality formality, DisplayOrder displayOrder, boolean z) {
        this.impl = new PersonNameFormatterImpl(locale, length, usage, formality, displayOrder, z);
    }

    @Deprecated
    public PersonNameFormatter(Locale locale, String[] strArr, String[] strArr2, String[] strArr3, String[] strArr4) {
        this.impl = new PersonNameFormatterImpl(locale, strArr, strArr2, strArr3, strArr4);
    }

    public static Builder builder() {
        return new Builder();
    }

    public String formatToString(PersonName personName) {
        return this.impl.formatToString(personName);
    }

    public Builder toBuilder() {
        Builder builder = builder();
        builder.setLocale(this.impl.getLocale());
        builder.setLength(this.impl.getLength());
        builder.setUsage(this.impl.getUsage());
        builder.setFormality(this.impl.getFormality());
        builder.setDisplayOrder(this.impl.getDisplayOrder());
        builder.setSurnameAllCaps(this.impl.getSurnameAllCaps());
        return builder;
    }

    @Deprecated
    public String toString() {
        return this.impl.toString();
    }
}
