package com.ibm.icu.impl.personname;

import com.ibm.icu.impl.locale.LanguageTag;
import com.ibm.icu.text.PersonName;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes4.dex */
class PersonNamePattern {
    private Element[] patternElements;
    private String patternText;

    private interface Element {
        String format(PersonName personName);

        boolean isLiteral();

        boolean isPopulated(PersonName personName);
    }

    public static PersonNamePattern[] makePatterns(String[] strArr, PersonNameFormatterImpl personNameFormatterImpl) {
        PersonNamePattern[] personNamePatternArr = new PersonNamePattern[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            personNamePatternArr[i] = new PersonNamePattern(strArr[i], personNameFormatterImpl);
        }
        return personNamePatternArr;
    }

    public String toString() {
        return this.patternText;
    }

    private PersonNamePattern(String str, PersonNameFormatterImpl personNameFormatterImpl) {
        this.patternText = str;
        ArrayList arrayList = new ArrayList();
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        boolean z2 = false;
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (z) {
                sb.append(cCharAt);
                z = false;
            } else if (cCharAt == '\\') {
                z = true;
            } else if (cCharAt != '{') {
                if (cCharAt != '}') {
                    sb.append(cCharAt);
                } else if (z2) {
                    if (sb.length() > 0) {
                        arrayList.add(new NameFieldImpl(sb.toString(), personNameFormatterImpl));
                        sb = new StringBuilder();
                        z2 = false;
                    } else {
                        throw new IllegalArgumentException("No field name inside braces");
                    }
                } else {
                    throw new IllegalArgumentException("Unmatched closing brace in literal text");
                }
            } else if (!z2) {
                if (sb.length() > 0) {
                    arrayList.add(new LiteralText(sb.toString()));
                    sb = new StringBuilder();
                }
                z2 = true;
            } else {
                throw new IllegalArgumentException("Nested braces are not allowed in name patterns");
            }
        }
        if (sb.length() > 0) {
            arrayList.add(new LiteralText(sb.toString()));
        }
        this.patternElements = (Element[]) arrayList.toArray(new Element[0]);
    }

    public String format(PersonName personName) {
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        StringBuilder sb3 = new StringBuilder();
        PersonName personNameHackNameForEmptyFields = hackNameForEmptyFields(personName);
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        for (Element element : this.patternElements) {
            if (!element.isLiteral()) {
                String str = element.format(personNameHackNameForEmptyFields);
                if (str != null && !str.isEmpty()) {
                    if (z) {
                        sb.append(coalesce(sb2, sb3));
                        sb.append(str);
                        z = false;
                        z2 = false;
                    } else {
                        sb.append((CharSequence) sb2);
                        sb2.setLength(0);
                        sb.append(element.format(personNameHackNameForEmptyFields));
                        z2 = false;
                    }
                    z3 = true;
                } else if (!z3) {
                    sb2.setLength(0);
                    z2 = true;
                } else {
                    sb3.setLength(0);
                    z = true;
                }
            } else if (!z2) {
                if (z) {
                    sb3.append(element.format(personNameHackNameForEmptyFields));
                } else {
                    sb2.append(element.format(personNameHackNameForEmptyFields));
                }
            }
        }
        if (!z) {
            sb.append((CharSequence) sb2);
        }
        return sb.toString();
    }

    public int numPopulatedFields(PersonName personName) {
        int i = 0;
        for (Element element : this.patternElements) {
            i += element.isPopulated(personName) ? 1 : 0;
        }
        return i;
    }

    public int numEmptyFields(PersonName personName) {
        int i = 0;
        for (Element element : this.patternElements) {
            i += (element.isLiteral() || element.isPopulated(personName)) ? 0 : 1;
        }
        return i;
    }

    private String coalesce(StringBuilder sb, StringBuilder sb2) {
        if (endsWith(sb, sb2)) {
            sb2.setLength(0);
        }
        int i = 0;
        while (i < sb.length() && !Character.isWhitespace(sb.charAt(i))) {
            i++;
        }
        int length = sb2.length() - 1;
        while (length >= 0 && !Character.isWhitespace(sb2.charAt(length))) {
            length--;
        }
        if (i < sb.length()) {
            i++;
        } else if (length >= 0) {
            length--;
        }
        String str = sb.substring(0, i) + sb2.substring(length + 1);
        sb.setLength(0);
        sb2.setLength(0);
        return str;
    }

    private boolean endsWith(StringBuilder sb, StringBuilder sb2) {
        int length = sb.length() - 1;
        int length2 = sb2.length() - 1;
        while (length >= 0 && length2 >= 0 && sb.charAt(length) == sb2.charAt(length2)) {
            length--;
            length2--;
        }
        return length2 < 0;
    }

    private PersonName hackNameForEmptyFields(PersonName personName) {
        if (personName.getFieldValue(PersonName.NameField.SURNAME, Collections.EMPTY_SET) != null) {
            return personName;
        }
        for (Element element : this.patternElements) {
            if (!element.isLiteral()) {
                NameFieldImpl nameFieldImpl = (NameFieldImpl) element;
                if (nameFieldImpl.fieldID == PersonName.NameField.GIVEN && !nameFieldImpl.modifiers.containsKey(PersonName.FieldModifier.INITIAL)) {
                    return personName;
                }
            }
        }
        return new GivenToSurnamePersonName(personName);
    }

    private static class LiteralText implements Element {
        private String text;

        @Override // com.ibm.icu.impl.personname.PersonNamePattern.Element
        public boolean isLiteral() {
            return true;
        }

        @Override // com.ibm.icu.impl.personname.PersonNamePattern.Element
        public boolean isPopulated(PersonName personName) {
            return false;
        }

        public LiteralText(String str) {
            this.text = str;
        }

        public String toString() {
            return this.text;
        }

        @Override // com.ibm.icu.impl.personname.PersonNamePattern.Element
        public String format(PersonName personName) {
            return this.text;
        }
    }

    private static class NameFieldImpl implements Element {
        private PersonName.NameField fieldID;
        private Map<PersonName.FieldModifier, FieldModifierImpl> modifiers;

        @Override // com.ibm.icu.impl.personname.PersonNamePattern.Element
        public boolean isLiteral() {
            return false;
        }

        public NameFieldImpl(String str, PersonNameFormatterImpl personNameFormatterImpl) {
            ArrayList<PersonName.FieldModifier> arrayList = new ArrayList();
            StringTokenizer stringTokenizer = new StringTokenizer(str, LanguageTag.SEP);
            this.fieldID = PersonName.NameField.forString(stringTokenizer.nextToken());
            while (stringTokenizer.hasMoreTokens()) {
                arrayList.add(PersonName.FieldModifier.forString(stringTokenizer.nextToken()));
            }
            if (this.fieldID == PersonName.NameField.SURNAME && personNameFormatterImpl.shouldCapitalizeSurname()) {
                arrayList.add(PersonName.FieldModifier.ALL_CAPS);
            }
            this.modifiers = new HashMap();
            for (PersonName.FieldModifier fieldModifier : arrayList) {
                this.modifiers.put(fieldModifier, FieldModifierImpl.forName(fieldModifier, personNameFormatterImpl));
            }
            if (this.modifiers.containsKey(PersonName.FieldModifier.RETAIN) && this.modifiers.containsKey(PersonName.FieldModifier.INITIAL)) {
                ((FieldModifierImpl.InitialModifier) this.modifiers.get(PersonName.FieldModifier.INITIAL)).setRetainPunctuation(true);
            }
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("{");
            sb.append(this.fieldID);
            for (PersonName.FieldModifier fieldModifier : this.modifiers.keySet()) {
                sb.append(LanguageTag.SEP);
                sb.append(fieldModifier.toString());
            }
            sb.append("}");
            return sb.toString();
        }

        @Override // com.ibm.icu.impl.personname.PersonNamePattern.Element
        public String format(PersonName personName) {
            HashSet hashSet = new HashSet(this.modifiers.keySet());
            String fieldValue = personName.getFieldValue(this.fieldID, hashSet);
            if (fieldValue != null) {
                Iterator<PersonName.FieldModifier> it2 = hashSet.iterator();
                while (it2.hasNext()) {
                    fieldValue = this.modifiers.get(it2.next()).modifyField(fieldValue);
                }
            }
            return fieldValue;
        }

        @Override // com.ibm.icu.impl.personname.PersonNamePattern.Element
        public boolean isPopulated(PersonName personName) {
            String str = format(personName);
            return (str == null || str.isEmpty()) ? false : true;
        }
    }

    private static class GivenToSurnamePersonName implements PersonName {
        private PersonName underlyingPersonName;

        public GivenToSurnamePersonName(PersonName personName) {
            this.underlyingPersonName = personName;
        }

        public String toString() {
            return "Inverted version of " + this.underlyingPersonName.toString();
        }

        @Override // com.ibm.icu.text.PersonName
        public Locale getNameLocale() {
            return this.underlyingPersonName.getNameLocale();
        }

        @Override // com.ibm.icu.text.PersonName
        public PersonName.PreferredOrder getPreferredOrder() {
            return this.underlyingPersonName.getPreferredOrder();
        }

        @Override // com.ibm.icu.text.PersonName
        public String getFieldValue(PersonName.NameField nameField, Set<PersonName.FieldModifier> set) {
            if (nameField == PersonName.NameField.SURNAME) {
                return this.underlyingPersonName.getFieldValue(PersonName.NameField.GIVEN, set);
            }
            if (nameField == PersonName.NameField.GIVEN) {
                return null;
            }
            return this.underlyingPersonName.getFieldValue(nameField, set);
        }
    }
}
