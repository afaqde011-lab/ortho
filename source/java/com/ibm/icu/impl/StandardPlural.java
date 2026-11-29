package com.ibm.icu.impl;

import com.facebook.internal.FacebookRequestErrorClassification;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public enum StandardPlural {
    ZERO("zero"),
    ONE("one"),
    TWO("two"),
    FEW("few"),
    MANY("many"),
    OTHER(FacebookRequestErrorClassification.KEY_OTHER),
    EQ_0("=0"),
    EQ_1("=1");

    public static final int COUNT;
    public static final int OTHER_INDEX = OTHER.ordinal();
    public static final List<StandardPlural> VALUES;
    private final String keyword;

    static {
        List<StandardPlural> listUnmodifiableList = Collections.unmodifiableList(Arrays.asList(values()));
        VALUES = listUnmodifiableList;
        COUNT = listUnmodifiableList.size();
    }

    StandardPlural(String str) {
        this.keyword = str;
    }

    public static final StandardPlural fromString(CharSequence charSequence) {
        StandardPlural standardPluralOrNullFromString = orNullFromString(charSequence);
        if (standardPluralOrNullFromString != null) {
            return standardPluralOrNullFromString;
        }
        throw new IllegalArgumentException(charSequence.toString());
    }

    public static final int indexFromString(CharSequence charSequence) {
        StandardPlural standardPluralOrNullFromString = orNullFromString(charSequence);
        if (standardPluralOrNullFromString != null) {
            return standardPluralOrNullFromString.ordinal();
        }
        throw new IllegalArgumentException(charSequence.toString());
    }

    public static final int indexOrNegativeFromString(CharSequence charSequence) {
        StandardPlural standardPluralOrNullFromString = orNullFromString(charSequence);
        if (standardPluralOrNullFromString != null) {
            return standardPluralOrNullFromString.ordinal();
        }
        return -1;
    }

    public static final int indexOrOtherIndexFromString(CharSequence charSequence) {
        StandardPlural standardPluralOrNullFromString = orNullFromString(charSequence);
        return standardPluralOrNullFromString != null ? standardPluralOrNullFromString.ordinal() : OTHER.ordinal();
    }

    public static final StandardPlural orNullFromString(CharSequence charSequence) {
        int length = charSequence.length();
        if (length == 1) {
            if (charSequence.charAt(0) == '0') {
                return EQ_0;
            }
            if (charSequence.charAt(0) == '1') {
                return EQ_1;
            }
            return null;
        }
        if (length == 2) {
            if ("=0".contentEquals(charSequence)) {
                return EQ_0;
            }
            if ("=1".contentEquals(charSequence)) {
                return EQ_1;
            }
            return null;
        }
        if (length == 3) {
            if ("one".contentEquals(charSequence)) {
                return ONE;
            }
            if ("two".contentEquals(charSequence)) {
                return TWO;
            }
            if ("few".contentEquals(charSequence)) {
                return FEW;
            }
            return null;
        }
        if (length != 4) {
            if (length == 5 && FacebookRequestErrorClassification.KEY_OTHER.contentEquals(charSequence)) {
                return OTHER;
            }
            return null;
        }
        if ("many".contentEquals(charSequence)) {
            return MANY;
        }
        if ("zero".contentEquals(charSequence)) {
            return ZERO;
        }
        return null;
    }

    public static final StandardPlural orOtherFromString(CharSequence charSequence) {
        StandardPlural standardPluralOrNullFromString = orNullFromString(charSequence);
        return standardPluralOrNullFromString != null ? standardPluralOrNullFromString : OTHER;
    }

    public final String getKeyword() {
        return this.keyword;
    }
}
