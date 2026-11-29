package com.ibm.icu.text;

import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes5.dex */
public interface PersonName {

    public enum PreferredOrder {
        DEFAULT,
        GIVEN_FIRST,
        SURNAME_FIRST
    }

    String getFieldValue(NameField nameField, Set<FieldModifier> set);

    Locale getNameLocale();

    PreferredOrder getPreferredOrder();

    public enum NameField {
        TITLE("title"),
        GIVEN("given"),
        GIVEN2("given2"),
        SURNAME("surname"),
        SURNAME2("surname2"),
        GENERATION("generation"),
        CREDENTIALS("credentials");

        private final String name;

        NameField(String str) {
            this.name = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.name;
        }

        @Deprecated
        public static NameField forString(String str) {
            for (NameField nameField : values()) {
                if (nameField.name.equals(str)) {
                    return nameField;
                }
            }
            throw new IllegalArgumentException("Invalid field name " + str);
        }
    }

    public enum FieldModifier {
        INFORMAL("informal"),
        PREFIX("prefix"),
        CORE("core"),
        INITIAL("initial"),
        MONOGRAM("monogram"),
        ALL_CAPS("allCaps"),
        RETAIN("retain"),
        INITIAL_CAP("initialCap"),
        GENITIVE("genitive"),
        VOCATIVE("vocative");

        private final String name;

        FieldModifier(String str) {
            this.name = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.name;
        }

        public static FieldModifier forString(String str) {
            for (FieldModifier fieldModifier : values()) {
                if (fieldModifier.name.equals(str)) {
                    return fieldModifier;
                }
            }
            throw new IllegalArgumentException("Invalid modifier name " + str);
        }
    }
}
