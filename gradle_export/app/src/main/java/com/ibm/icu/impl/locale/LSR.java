package com.ibm.icu.impl.locale;

import androidx.core.view.ViewCompat;
import com.ibm.icu.lang.UScript;
import java.util.List;
import java.util.Objects;
import org.apache.commons.codec.language.Soundex;

/* JADX INFO: loaded from: classes4.dex */
public final class LSR {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final boolean DEBUG_OUTPUT = false;
    public static final int DONT_CARE_FLAGS = 0;
    public static final int EXPLICIT_LANGUAGE = 4;
    public static final int EXPLICIT_LSR = 7;
    public static final int EXPLICIT_REGION = 1;
    public static final int EXPLICIT_SCRIPT = 2;
    public static final int IMPLICIT_LSR = 0;
    public static final int REGION_INDEX_LIMIT = 1677;
    public final int flags;
    public final String language;
    public final String region;
    final int regionIndex;
    public final String script;

    public LSR(String str, String str2, String str3, int i) {
        this.language = str;
        this.script = str2;
        this.region = str3;
        this.regionIndex = indexForRegion(str3);
        this.flags = i;
    }

    public static final int indexForRegion(String str) {
        int iCharAt;
        int iCharAt2;
        int iCharAt3;
        int iCharAt4;
        if (str.length() == 2) {
            int iCharAt5 = str.charAt(0) - 'A';
            if (iCharAt5 < 0 || 25 < iCharAt5 || (iCharAt4 = str.charAt(1) - 'A') < 0 || 25 < iCharAt4) {
                return 0;
            }
            return (iCharAt5 * 26) + iCharAt4 + 1001;
        }
        if (str.length() != 3 || (iCharAt = str.charAt(0) - '0') < 0 || 9 < iCharAt || (iCharAt2 = str.charAt(1) - '0') < 0 || 9 < iCharAt2 || (iCharAt3 = str.charAt(2) - '0') < 0 || 9 < iCharAt3) {
            return 0;
        }
        return (((iCharAt * 10) + iCharAt2) * 10) + iCharAt3 + 1;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(this.language);
        if (!this.script.isEmpty()) {
            sb.append(Soundex.SILENT_MARKER);
            sb.append(this.script);
        }
        if (!this.region.isEmpty()) {
            sb.append(Soundex.SILENT_MARKER);
            sb.append(this.region);
        }
        return sb.toString();
    }

    public boolean isEquivalentTo(LSR lsr) {
        return this.language.equals(lsr.language) && this.script.equals(lsr.script) && this.region.equals(lsr.region);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || obj.getClass() != getClass()) {
            return false;
        }
        LSR lsr = (LSR) obj;
        return this.language.equals(lsr.language) && this.script.equals(lsr.script) && this.region.equals(lsr.region) && this.flags == lsr.flags;
    }

    public int hashCode() {
        return Objects.hash(this.language, this.script, this.region, Integer.valueOf(this.flags));
    }

    private int encodeLanguageToInt() {
        return (this.language.charAt(0) - '`') + ((this.language.charAt(1) - '`') * 27) + (this.language.length() != 2 ? (this.language.charAt(2) - '`') * 729 : 0);
    }

    private int encodeScriptToInt() {
        return UScript.getCodeFromName(this.script);
    }

    private int encodeRegionToInt(List<String> list) {
        if (this.region.length() == 3) {
            int iIndexOf = list.indexOf(this.region);
            if (iIndexOf >= 0) {
                return iIndexOf;
            }
            throw new IllegalStateException("Please add '" + this.region + "' to M49 in LocaleDistanceMapper.java");
        }
        return (this.region.charAt(0) - '@') + ((this.region.charAt(1) - '@') * 27);
    }

    public int encodeToIntForResource(List<String> list) {
        return (encodeScriptToInt() << 24) | (encodeLanguageToInt() + (encodeRegionToInt(list) * 19683));
    }

    private static String toLanguage(int i) {
        if (i == 0) {
            return "";
        }
        if (i == 1) {
            return "skip";
        }
        int i2 = (i & ViewCompat.MEASURED_SIZE_MASK) % 19683;
        StringBuilder sb = new StringBuilder(3);
        sb.append((char) ((i2 % 27) + 96));
        sb.append((char) (((i2 / 27) % 27) + 96));
        int i3 = i2 / 729;
        if (i3 != 0) {
            sb.append((char) (i3 + 96));
        }
        return sb.toString();
    }

    private static String toScript(int i) {
        if (i == 0) {
            return "";
        }
        if (i == 1) {
            return "script";
        }
        return UScript.getShortName((i >> 24) & 255);
    }

    private static String toRegion(int i, String[] strArr) {
        if (i == 0 || i == 1) {
            return "";
        }
        int i2 = ((i & ViewCompat.MEASURED_SIZE_MASK) / 19683) % 729;
        if (i2 < 27) {
            return strArr[i2];
        }
        StringBuilder sb = new StringBuilder(3);
        sb.append((char) ((i2 % 27) + 64));
        sb.append((char) (((i2 / 27) % 27) + 64));
        return sb.toString();
    }

    public static LSR[] decodeInts(int[] iArr, String[] strArr) {
        LSR[] lsrArr = new LSR[iArr.length];
        for (int i = 0; i < iArr.length; i++) {
            int i2 = iArr[i];
            lsrArr[i] = new LSR(toLanguage(i2), toScript(i2), toRegion(i2, strArr), 0);
        }
        return lsrArr;
    }
}
