package com.ibm.icu.impl.locale;

import com.ibm.icu.impl.ICUData;
import com.ibm.icu.impl.ICUResourceBundle;
import com.ibm.icu.impl.UResource;
import com.ibm.icu.util.BytesTrie;
import com.ibm.icu.util.Region;
import com.ibm.icu.util.ULocale;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.MissingResourceException;
import java.util.TreeMap;
import org.apache.commons.codec.language.Soundex;

/* JADX INFO: loaded from: classes4.dex */
public final class LikelySubtags {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final boolean DEBUG_OUTPUT = false;
    public static final LikelySubtags INSTANCE = new LikelySubtags(Data.load());
    private static final String PSEUDO_ACCENTS_PREFIX = "'";
    private static final String PSEUDO_BIDI_PREFIX = "+";
    private static final String PSEUDO_CRACKED_PREFIX = ",";
    public static final int SKIP_SCRIPT = 1;
    private final int defaultLsrIndex;
    private final Map<String, String> languageAliases;
    private final LSR[] lsrs;
    private final Map<String, String> regionAliases;
    private final BytesTrie trie;
    private final long[] trieFirstLetterStates = new long[26];
    private final long trieUndState;
    private final long trieUndZzzzState;

    public static final class Data {
        public final Map<String, String> languageAliases;
        public final LSR[] lsrs;
        public final Map<String, String> regionAliases;
        public final byte[] trie;

        public int hashCode() {
            return 1;
        }

        public Data(Map<String, String> map, Map<String, String> map2, byte[] bArr, LSR[] lsrArr) {
            this.languageAliases = map;
            this.regionAliases = map2;
            this.trie = bArr;
            this.lsrs = lsrArr;
        }

        private static UResource.Value getValue(UResource.Table table, String str, UResource.Value value) {
            if (table.findValue(str, value)) {
                return value;
            }
            throw new MissingResourceException("langInfo.res missing data", "", "likely/" + str);
        }

        public static Data load() throws MissingResourceException {
            Map map;
            Map map2;
            UResource.Value valueWithFallback = ICUResourceBundle.getBundleInstance(ICUData.ICU_BASE_NAME, "langInfo", ICUResourceBundle.ICU_DATA_CLASS_LOADER, ICUResourceBundle.OpenType.DIRECT).getValueWithFallback("likely");
            UResource.Table table = valueWithFallback.getTable();
            if (table.findValue("languageAliases", valueWithFallback)) {
                String[] stringArray = valueWithFallback.getStringArray();
                map = new HashMap(stringArray.length / 2);
                for (int i = 0; i < stringArray.length; i += 2) {
                    map.put(stringArray[i], stringArray[i + 1]);
                }
            } else {
                map = Collections.EMPTY_MAP;
            }
            if (table.findValue("regionAliases", valueWithFallback)) {
                String[] stringArray2 = valueWithFallback.getStringArray();
                map2 = new HashMap(stringArray2.length / 2);
                for (int i2 = 0; i2 < stringArray2.length; i2 += 2) {
                    map2.put(stringArray2[i2], stringArray2[i2 + 1]);
                }
            } else {
                map2 = Collections.EMPTY_MAP;
            }
            ByteBuffer binary = getValue(table, "trie", valueWithFallback).getBinary();
            byte[] bArr = new byte[binary.remaining()];
            binary.get(bArr);
            return new Data(map, map2, bArr, LSR.decodeInts(getValue(table, "lsrnum", valueWithFallback).getIntVector(), getValue(table, "m49", valueWithFallback).getStringArray()));
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && getClass().equals(obj.getClass())) {
                Data data = (Data) obj;
                if (this.languageAliases.equals(data.languageAliases) && this.regionAliases.equals(data.regionAliases) && Arrays.equals(this.trie, data.trie) && Arrays.equals(this.lsrs, data.lsrs)) {
                    return true;
                }
            }
            return false;
        }
    }

    private LikelySubtags(Data data) {
        this.languageAliases = data.languageAliases;
        this.regionAliases = data.regionAliases;
        BytesTrie bytesTrie = new BytesTrie(data.trie, 0);
        this.trie = bytesTrie;
        this.lsrs = data.lsrs;
        bytesTrie.next(42);
        this.trieUndState = bytesTrie.getState64();
        bytesTrie.next(42);
        this.trieUndZzzzState = bytesTrie.getState64();
        bytesTrie.next(42);
        this.defaultLsrIndex = bytesTrie.getValue();
        bytesTrie.reset();
        for (char c = 'a'; c <= 'z'; c = (char) (c + 1)) {
            if (this.trie.next(c) == BytesTrie.Result.NO_VALUE) {
                this.trieFirstLetterStates[c - 'a'] = this.trie.getState64();
            }
            this.trie.reset();
        }
    }

    public ULocale canonicalize(ULocale uLocale) {
        String language = uLocale.getLanguage();
        String str = this.languageAliases.get(language);
        String country = uLocale.getCountry();
        String str2 = this.regionAliases.get(country);
        if (str == null && str2 == null) {
            return uLocale;
        }
        if (str != null) {
            language = str;
        }
        String script = uLocale.getScript();
        if (str2 != null) {
            country = str2;
        }
        return new ULocale(language, script, country);
    }

    private static String getCanonical(Map<String, String> map, String str) {
        String str2 = map.get(str);
        return str2 == null ? str : str2;
    }

    public LSR makeMaximizedLsrFrom(ULocale uLocale, boolean z) {
        if (uLocale.getName().startsWith("@x=")) {
            return new LSR(uLocale.toLanguageTag(), "", "", 7);
        }
        LSR lsrMakeMaximizedLsr = makeMaximizedLsr(uLocale.getLanguage(), uLocale.getScript(), uLocale.getCountry(), uLocale.getVariant(), z);
        return (lsrMakeMaximizedLsr.language.isEmpty() && lsrMakeMaximizedLsr.script.isEmpty() && lsrMakeMaximizedLsr.region.isEmpty()) ? new LSR(uLocale.getLanguage(), uLocale.getScript(), uLocale.getCountry(), 7) : lsrMakeMaximizedLsr;
    }

    public LSR makeMaximizedLsrFrom(Locale locale) {
        String languageTag = locale.toLanguageTag();
        if (languageTag.startsWith("x-") || languageTag.startsWith("und-x-")) {
            return new LSR(languageTag, "", "", 7);
        }
        return makeMaximizedLsr(locale.getLanguage(), locale.getScript(), locale.getCountry(), locale.getVariant(), false);
    }

    private LSR makeMaximizedLsr(String str, String str2, String str3, String str4, boolean z) {
        if (!z) {
            if (str3.length() == 2 && str3.charAt(0) == 'X') {
                switch (str3.charAt(1)) {
                    case 'A':
                        return new LSR(PSEUDO_ACCENTS_PREFIX + str, PSEUDO_ACCENTS_PREFIX + str2, str3, 7);
                    case 'B':
                        return new LSR("+" + str, "+" + str2, str3, 7);
                    case 'C':
                        return new LSR(PSEUDO_CRACKED_PREFIX + str, PSEUDO_CRACKED_PREFIX + str2, str3, 7);
                }
            }
            if (str4.startsWith("PS")) {
                int i = str3.isEmpty() ? 6 : 7;
                str4.hashCode();
                switch (str4) {
                    case "PSBIDI":
                        String str5 = "+" + str;
                        String str6 = "+" + str2;
                        if (str3.isEmpty()) {
                            str3 = "XB";
                        }
                        return new LSR(str5, str6, str3, i);
                    case "PSACCENT":
                        String str7 = PSEUDO_ACCENTS_PREFIX + str;
                        String str8 = PSEUDO_ACCENTS_PREFIX + str2;
                        if (str3.isEmpty()) {
                            str3 = "XA";
                        }
                        return new LSR(str7, str8, str3, i);
                    case "PSCRACK":
                        String str9 = PSEUDO_CRACKED_PREFIX + str;
                        String str10 = PSEUDO_CRACKED_PREFIX + str2;
                        if (str3.isEmpty()) {
                            str3 = "XC";
                        }
                        return new LSR(str9, str10, str3, i);
                }
            }
        }
        return maximize(getCanonical(this.languageAliases, str), str2, getCanonical(this.regionAliases, str3), z);
    }

    private boolean isMacroregion(String str) {
        Region.RegionType type = Region.getInstance(str).getType();
        return type == Region.RegionType.WORLD || type == Region.RegionType.CONTINENT || type == Region.RegionType.SUBCONTINENT;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0076  */
    /* JADX WARN: Code duplicated, block: B:32:0x0078  */
    /* JADX WARN: Code duplicated, block: B:34:0x007b  */
    /* JADX WARN: Code duplicated, block: B:35:0x0085  */
    /* JADX WARN: Code duplicated, block: B:40:0x0097  */
    /* JADX WARN: Code duplicated, block: B:42:0x009a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:43:0x009c  */
    /* JADX WARN: Code duplicated, block: B:45:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:47:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:49:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:51:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:54:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:55:0x00da  */
    /* JADX WARN: Code duplicated, block: B:57:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:59:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:62:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:63:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:65:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:66:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:70:0x0107 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:80:0x0121  */
    /* JADX WARN: Code duplicated, block: B:82:0x0124 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:86:0x012b  */
    /* JADX WARN: Code duplicated, block: B:88:0x012f  */
    /* JADX WARN: Code duplicated, block: B:90:0x0133  */
    /* JADX WARN: Code duplicated, block: B:92:0x0137  */
    /* JADX WARN: Code duplicated, block: B:93:0x0139  */
    /* JADX WARN: Code duplicated, block: B:95:0x013c  */
    /* JADX WARN: Code duplicated, block: B:96:0x013e  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v5, types: [int] */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v11, types: [int] */
    /* JADX WARN: Type inference failed for: r3v13 */
    /* JADX WARN: Type inference failed for: r3v8 */
    private LSR maximize(String str, String str2, String str3, boolean z) {
        long j;
        int iTrieNext;
        boolean z2;
        long state64;
        boolean z3;
        boolean z4;
        boolean z5;
        boolean z6;
        ?? r3;
        LSR lsr;
        String str4;
        int i;
        int i2;
        int iCharAt;
        String str5 = str;
        if (str5.equals("und")) {
            str5 = "";
        }
        String str6 = str2;
        if (str6.equals("Zzzz")) {
            str6 = "";
        }
        String str7 = str3;
        if (str7.equals("ZZ")) {
            str7 = "";
        }
        if (!str6.isEmpty() && !str7.isEmpty() && !str5.isEmpty()) {
            return new LSR(str5, str6, str7, 7);
        }
        BytesTrie bytesTrie = new BytesTrie(this.trie);
        boolean zIsEmpty = true;
        if (str5.length() >= 2 && (iCharAt = str5.charAt(0) - 'a') >= 0 && iCharAt <= 25) {
            j = 0;
            long j2 = this.trieFirstLetterStates[iCharAt];
            if (j2 != 0) {
                iTrieNext = trieNext(bytesTrie.resetToState64(j2), str5, 1);
            }
            if (iTrieNext >= 0) {
                z2 = true;
            } else {
                z2 = false;
            }
            if (iTrieNext >= 0) {
                z3 = !str5.isEmpty();
                state64 = bytesTrie.getState64();
            } else {
                bytesTrie.resetToState64(this.trieUndState);
                state64 = j;
                z3 = true;
            }
            if (iTrieNext >= 0 || str6.isEmpty()) {
                z4 = false;
            } else {
                z4 = true;
            }
            if (iTrieNext > 0) {
                if (iTrieNext == 1) {
                    iTrieNext = 0;
                }
                z6 = !str6.isEmpty();
            } else {
                iTrieNext = trieNext(bytesTrie, str6, 0);
                if (iTrieNext >= 0) {
                    z6 = !str6.isEmpty();
                    state64 = bytesTrie.getState64();
                } else if (state64 == j) {
                    bytesTrie.resetToState64(this.trieUndZzzzState);
                    z5 = true;
                    iTrieNext = iTrieNext;
                } else {
                    bytesTrie.resetToState64(state64);
                    iTrieNext = trieNext(bytesTrie, "", 0);
                    state64 = bytesTrie.getState64();
                    z5 = true;
                }
                if (iTrieNext > 0) {
                    zIsEmpty = true ^ str7.isEmpty();
                } else {
                    iTrieNext = trieNext(bytesTrie, str7, 0);
                    if (iTrieNext >= 0) {
                        if (!str7.isEmpty() || isMacroregion(str7)) {
                            r3 = 0;
                            zIsEmpty = false;
                        } else {
                            r3 = 1;
                        }
                    } else if (state64 == j) {
                        iTrieNext = this.defaultLsrIndex;
                    } else {
                        bytesTrie.resetToState64(state64);
                        iTrieNext = trieNext(bytesTrie, "", 0);
                    }
                    lsr = this.lsrs[iTrieNext];
                    if (z || z2 || z4 || (zIsEmpty && str5.isEmpty())) {
                        str4 = str5.isEmpty() ? "und" : str5;
                        if (z3 && !z5 && r3 == 0) {
                            return lsr;
                        }
                        if (!z3) {
                            str4 = lsr.language;
                        }
                        if (!z5) {
                            str6 = lsr.script;
                        }
                        if (r3 == 0) {
                            str7 = lsr.region;
                        }
                        if (z3) {
                            i = 4;
                        } else {
                            i = 0;
                        }
                        if (z5) {
                            i2 = 2;
                        } else {
                            i2 = 0;
                        }
                        return new LSR(str4, str6, str7, i + i2 + r3);
                    }
                    return new LSR("", "", "", 7);
                }
                r3 = zIsEmpty;
                zIsEmpty = false;
                lsr = this.lsrs[iTrieNext];
                if (z) {
                }
                if (str5.isEmpty()) {
                }
                if (z3) {
                }
                if (!z3) {
                    str4 = lsr.language;
                }
                if (!z5) {
                    str6 = lsr.script;
                }
                if (r3 == 0) {
                    str7 = lsr.region;
                }
                if (z3) {
                    i = 4;
                } else {
                    i = 0;
                }
                if (z5) {
                    i2 = 2;
                } else {
                    i2 = 0;
                }
                return new LSR(str4, str6, str7, i + i2 + r3);
            }
            z5 = z6;
            if (iTrieNext > 0) {
                zIsEmpty = true ^ str7.isEmpty();
            } else {
                iTrieNext = trieNext(bytesTrie, str7, 0);
                if (iTrieNext >= 0) {
                    if (str7.isEmpty()) {
                        r3 = 0;
                        zIsEmpty = false;
                    } else {
                        r3 = 0;
                        zIsEmpty = false;
                    }
                } else if (state64 == j) {
                    iTrieNext = this.defaultLsrIndex;
                } else {
                    bytesTrie.resetToState64(state64);
                    iTrieNext = trieNext(bytesTrie, "", 0);
                }
                lsr = this.lsrs[iTrieNext];
                if (z) {
                }
                if (str5.isEmpty()) {
                }
                if (z3) {
                }
                if (!z3) {
                    str4 = lsr.language;
                }
                if (!z5) {
                    str6 = lsr.script;
                }
                if (r3 == 0) {
                    str7 = lsr.region;
                }
                if (z3) {
                    i = 4;
                } else {
                    i = 0;
                }
                if (z5) {
                    i2 = 2;
                } else {
                    i2 = 0;
                }
                return new LSR(str4, str6, str7, i + i2 + r3);
            }
            r3 = zIsEmpty;
            zIsEmpty = false;
            lsr = this.lsrs[iTrieNext];
            if (z) {
            }
            if (str5.isEmpty()) {
            }
            if (z3) {
            }
            if (!z3) {
                str4 = lsr.language;
            }
            if (!z5) {
                str6 = lsr.script;
            }
            if (r3 == 0) {
                str7 = lsr.region;
            }
            if (z3) {
                i = 4;
            } else {
                i = 0;
            }
            if (z5) {
                i2 = 2;
            } else {
                i2 = 0;
            }
            return new LSR(str4, str6, str7, i + i2 + r3);
        }
        j = 0;
        iTrieNext = trieNext(bytesTrie, str5, 0);
        if (iTrieNext >= 0) {
            z2 = true;
        } else {
            z2 = false;
        }
        if (iTrieNext >= 0) {
            z3 = !str5.isEmpty();
            state64 = bytesTrie.getState64();
        } else {
            bytesTrie.resetToState64(this.trieUndState);
            state64 = j;
            z3 = true;
        }
        if (iTrieNext >= 0) {
            z4 = false;
        } else {
            z4 = false;
        }
        if (iTrieNext > 0) {
            if (iTrieNext == 1) {
                iTrieNext = 0;
            }
            z6 = !str6.isEmpty();
        } else {
            iTrieNext = trieNext(bytesTrie, str6, 0);
            if (iTrieNext >= 0) {
                z6 = !str6.isEmpty();
                state64 = bytesTrie.getState64();
            } else if (state64 == j) {
                bytesTrie.resetToState64(this.trieUndZzzzState);
                z5 = true;
                iTrieNext = iTrieNext;
            } else {
                bytesTrie.resetToState64(state64);
                iTrieNext = trieNext(bytesTrie, "", 0);
                state64 = bytesTrie.getState64();
                z5 = true;
            }
            if (iTrieNext > 0) {
                zIsEmpty = true ^ str7.isEmpty();
            } else {
                iTrieNext = trieNext(bytesTrie, str7, 0);
                if (iTrieNext >= 0) {
                    if (str7.isEmpty()) {
                        r3 = 0;
                        zIsEmpty = false;
                    } else {
                        r3 = 0;
                        zIsEmpty = false;
                    }
                } else if (state64 == j) {
                    iTrieNext = this.defaultLsrIndex;
                } else {
                    bytesTrie.resetToState64(state64);
                    iTrieNext = trieNext(bytesTrie, "", 0);
                }
                lsr = this.lsrs[iTrieNext];
                if (z) {
                }
                if (str5.isEmpty()) {
                }
                if (z3) {
                }
                if (!z3) {
                    str4 = lsr.language;
                }
                if (!z5) {
                    str6 = lsr.script;
                }
                if (r3 == 0) {
                    str7 = lsr.region;
                }
                if (z3) {
                    i = 4;
                } else {
                    i = 0;
                }
                if (z5) {
                    i2 = 2;
                } else {
                    i2 = 0;
                }
                return new LSR(str4, str6, str7, i + i2 + r3);
            }
            r3 = zIsEmpty;
            zIsEmpty = false;
            lsr = this.lsrs[iTrieNext];
            if (z) {
            }
            if (str5.isEmpty()) {
            }
            if (z3) {
            }
            if (!z3) {
                str4 = lsr.language;
            }
            if (!z5) {
                str6 = lsr.script;
            }
            if (r3 == 0) {
                str7 = lsr.region;
            }
            if (z3) {
                i = 4;
            } else {
                i = 0;
            }
            if (z5) {
                i2 = 2;
            } else {
                i2 = 0;
            }
            return new LSR(str4, str6, str7, i + i2 + r3);
        }
        z5 = z6;
        if (iTrieNext > 0) {
            zIsEmpty = true ^ str7.isEmpty();
        } else {
            iTrieNext = trieNext(bytesTrie, str7, 0);
            if (iTrieNext >= 0) {
                if (str7.isEmpty()) {
                    r3 = 0;
                    zIsEmpty = false;
                } else {
                    r3 = 0;
                    zIsEmpty = false;
                }
            } else if (state64 == j) {
                iTrieNext = this.defaultLsrIndex;
            } else {
                bytesTrie.resetToState64(state64);
                iTrieNext = trieNext(bytesTrie, "", 0);
            }
            lsr = this.lsrs[iTrieNext];
            if (z) {
            }
            if (str5.isEmpty()) {
            }
            if (z3) {
            }
            if (!z3) {
                str4 = lsr.language;
            }
            if (!z5) {
                str6 = lsr.script;
            }
            if (r3 == 0) {
                str7 = lsr.region;
            }
            if (z3) {
                i = 4;
            } else {
                i = 0;
            }
            if (z5) {
                i2 = 2;
            } else {
                i2 = 0;
            }
            return new LSR(str4, str6, str7, i + i2 + r3);
        }
        r3 = zIsEmpty;
        zIsEmpty = false;
        lsr = this.lsrs[iTrieNext];
        if (z) {
        }
        if (str5.isEmpty()) {
        }
        if (z3) {
        }
        if (!z3) {
            str4 = lsr.language;
        }
        if (!z5) {
            str6 = lsr.script;
        }
        if (r3 == 0) {
            str7 = lsr.region;
        }
        if (z3) {
            i = 4;
        } else {
            i = 0;
        }
        if (z5) {
            i2 = 2;
        } else {
            i2 = 0;
        }
        return new LSR(str4, str6, str7, i + i2 + r3);
    }

    int compareLikely(LSR lsr, LSR lsr2, int i) {
        int likelyIndex;
        int likelyIndex2;
        if (!lsr.language.equals(lsr2.language)) {
            return -4;
        }
        if (!lsr.script.equals(lsr2.script)) {
            if (i < 0 || (i & 2) != 0) {
                likelyIndex2 = getLikelyIndex(lsr.language, "");
                i = likelyIndex2 << 2;
            } else {
                likelyIndex2 = i >> 2;
            }
            return lsr.script.equals(this.lsrs[likelyIndex2].script) ? i | 1 : i & (-2);
        }
        if (lsr.region.equals(lsr2.region)) {
            return i & (-2);
        }
        if (i < 0 || (i & 2) == 0) {
            likelyIndex = getLikelyIndex(lsr.language, lsr.region);
            i = (likelyIndex << 2) | 2;
        } else {
            likelyIndex = i >> 2;
        }
        return lsr.region.equals(this.lsrs[likelyIndex].region) ? i | 1 : i & (-2);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0044  */
    private int getLikelyIndex(String str, String str2) {
        int iTrieNext;
        long state64;
        int iCharAt;
        if (str.equals("und")) {
            str = "";
        }
        if (str2.equals("Zzzz")) {
            str2 = "";
        }
        BytesTrie bytesTrie = new BytesTrie(this.trie);
        if (str.length() < 2 || (iCharAt = str.charAt(0) - 'a') < 0 || iCharAt > 25) {
            iTrieNext = trieNext(bytesTrie, str, 0);
        } else {
            long j = this.trieFirstLetterStates[iCharAt];
            if (j != 0) {
                iTrieNext = trieNext(bytesTrie.resetToState64(j), str, 1);
            } else {
                iTrieNext = trieNext(bytesTrie, str, 0);
            }
        }
        if (iTrieNext >= 0) {
            state64 = bytesTrie.getState64();
        } else {
            bytesTrie.resetToState64(this.trieUndState);
            state64 = 0;
        }
        if (iTrieNext <= 0) {
            iTrieNext = trieNext(bytesTrie, str2, 0);
            if (iTrieNext >= 0) {
                bytesTrie.getState64();
            } else if (state64 == 0) {
                bytesTrie.resetToState64(this.trieUndZzzzState);
            } else {
                bytesTrie.resetToState64(state64);
                iTrieNext = trieNext(bytesTrie, "", 0);
                bytesTrie.getState64();
            }
        } else if (iTrieNext == 1) {
            iTrieNext = 0;
        }
        return iTrieNext > 0 ? iTrieNext : trieNext(bytesTrie, "", 0);
    }

    private static final int trieNext(BytesTrie bytesTrie, String str, int i) {
        BytesTrie.Result next;
        if (str.isEmpty()) {
            next = bytesTrie.next(42);
        } else {
            int length = str.length() - 1;
            while (true) {
                char cCharAt = str.charAt(i);
                if (i < length) {
                    if (!bytesTrie.next(cCharAt).hasNext()) {
                        return -1;
                    }
                    i++;
                } else {
                    next = bytesTrie.next(cCharAt | 128);
                    break;
                }
            }
        }
        int i2 = AnonymousClass1.$SwitchMap$com$ibm$icu$util$BytesTrie$Result[next.ordinal()];
        if (i2 == 2) {
            return 0;
        }
        if (i2 == 3) {
            return 1;
        }
        if (i2 != 4) {
            return -1;
        }
        return bytesTrie.getValue();
    }

    /* JADX INFO: renamed from: com.ibm.icu.impl.locale.LikelySubtags$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$ibm$icu$util$BytesTrie$Result;

        static {
            int[] iArr = new int[BytesTrie.Result.values().length];
            $SwitchMap$com$ibm$icu$util$BytesTrie$Result = iArr;
            try {
                iArr[BytesTrie.Result.NO_MATCH.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$BytesTrie$Result[BytesTrie.Result.NO_VALUE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$BytesTrie$Result[BytesTrie.Result.INTERMEDIATE_VALUE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$BytesTrie$Result[BytesTrie.Result.FINAL_VALUE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public LSR minimizeSubtags(String str, String str2, String str3, ULocale.Minimize minimize) {
        LSR lsrMaximize = maximize(str, str2, str3, true);
        if (lsrMaximize.language.isEmpty() && lsrMaximize.region.isEmpty() && lsrMaximize.script.isEmpty()) {
            return new LSR(str, str2, str3, 7);
        }
        if (maximize(lsrMaximize.language, "", "", true).isEquivalentTo(lsrMaximize)) {
            return new LSR(lsrMaximize.language, "", "", 0);
        }
        if (ULocale.Minimize.FAVOR_REGION == minimize) {
            if (maximize(lsrMaximize.language, "", lsrMaximize.region, true).isEquivalentTo(lsrMaximize)) {
                return new LSR(lsrMaximize.language, "", lsrMaximize.region, 0);
            }
            if (maximize(lsrMaximize.language, lsrMaximize.script, "", true).isEquivalentTo(lsrMaximize)) {
                return new LSR(lsrMaximize.language, lsrMaximize.script, "", 0);
            }
        } else {
            if (maximize(lsrMaximize.language, lsrMaximize.script, "", true).isEquivalentTo(lsrMaximize)) {
                return new LSR(lsrMaximize.language, lsrMaximize.script, "", 0);
            }
            if (maximize(lsrMaximize.language, "", lsrMaximize.region, true).isEquivalentTo(lsrMaximize)) {
                return new LSR(lsrMaximize.language, "", lsrMaximize.region, 0);
            }
        }
        return new LSR(lsrMaximize.language, lsrMaximize.script, lsrMaximize.region, 0);
    }

    private Map<String, LSR> getTable() {
        TreeMap treeMap = new TreeMap();
        StringBuilder sb = new StringBuilder();
        Iterator<BytesTrie.Entry> itIterator2 = this.trie.iterator2();
        while (itIterator2.hasNext()) {
            BytesTrie.Entry next = itIterator2.next();
            int i = 0;
            sb.setLength(0);
            int iBytesLength = next.bytesLength();
            while (i < iBytesLength) {
                int i2 = i + 1;
                byte bByteAt = next.byteAt(i);
                if (bByteAt == 42) {
                    sb.append("*-");
                } else if (bByteAt >= 0) {
                    sb.append((char) bByteAt);
                } else {
                    sb.append((char) (bByteAt & 127));
                    sb.append(Soundex.SILENT_MARKER);
                }
                i = i2;
            }
            sb.setLength(sb.length() - 1);
            treeMap.put(sb.toString(), this.lsrs[next.value]);
        }
        return treeMap;
    }

    public String toString() {
        return getTable().toString();
    }
}
