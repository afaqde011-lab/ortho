package com.ibm.icu.impl.breakiter;

import com.ibm.icu.impl.Assert;
import com.ibm.icu.impl.CharacterIteration;
import com.ibm.icu.impl.ICUConfig;
import com.ibm.icu.impl.ICUData;
import com.ibm.icu.lang.UCharacter;
import com.ibm.icu.text.Normalizer;
import com.ibm.icu.text.UnicodeSet;
import com.ibm.icu.text.UnicodeSetIterator;
import com.ibm.icu.util.UResourceBundle;
import com.ibm.icu.util.UResourceBundleIterator;
import java.io.IOException;
import java.text.CharacterIterator;
import java.text.StringCharacterIterator;
import java.util.HashSet;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class CjkBreakEngine extends DictionaryBreakEngine {
    private static final int kMaxKatakanaGroupLength = 20;
    private static final int kMaxKatakanaLength = 8;
    private static final int kint32max = Integer.MAX_VALUE;
    private static final int maxSnlp = 255;
    private UnicodeSet fClosePunctuationSet;
    private DictionaryMatcher fDictionary;
    private UnicodeSet fDigitOrOpenPunctuationOrAlphabetSet;
    private UnicodeSet fHangulWordSet;
    private MlBreakEngine fMlBreakEngine;
    private HashSet<String> fSkipSet;
    private boolean isCj;

    public CjkBreakEngine(boolean z) throws IOException {
        this.fDictionary = null;
        this.isCj = false;
        UnicodeSet unicodeSet = new UnicodeSet("[\\uac00-\\ud7a3]");
        this.fHangulWordSet = unicodeSet;
        unicodeSet.freeze();
        UnicodeSet unicodeSet2 = new UnicodeSet("[[:Nd:][:Pi:][:Ps:][:Alphabetic:]]");
        this.fDigitOrOpenPunctuationOrAlphabetSet = unicodeSet2;
        unicodeSet2.freeze();
        UnicodeSet unicodeSet3 = new UnicodeSet("[[:Pc:][:Pd:][:Pe:][:Pf:][:Po:]]");
        this.fClosePunctuationSet = unicodeSet3;
        unicodeSet3.freeze();
        this.fSkipSet = new HashSet<>();
        this.fDictionary = DictionaryData.loadDictionaryFor("Hira");
        if (z) {
            setCharacters(this.fHangulWordSet);
            return;
        }
        this.isCj = true;
        setCharacters(new UnicodeSet("[[:Han:][:Hiragana:][:Katakana:]\\u30fc\\uff70\\uff9e\\uff9f]"));
        if (Boolean.parseBoolean(ICUConfig.get("com.ibm.icu.impl.breakiter.useMLPhraseBreaking", "false"))) {
            this.fMlBreakEngine = new MlBreakEngine(this.fDigitOrOpenPunctuationOrAlphabetSet, this.fClosePunctuationSet);
        } else {
            initializeJapanesePhraseParamater();
        }
    }

    private static int getKatakanaCost(int i) {
        int[] iArr = {8192, 984, 408, UCharacter.UnicodeBlock.OLD_NORTH_ARABIAN_ID, 204, UCharacter.UnicodeBlock.WARANG_CITI_ID, 300, 372, 480};
        if (i > 8) {
            return 8192;
        }
        return iArr[i];
    }

    private String getPatternFromText(CharacterIterator characterIterator, StringBuffer stringBuffer, int i, int i2) {
        stringBuffer.setLength(0);
        if (i2 > 0) {
            characterIterator.setIndex(i);
            stringBuffer.append(characterIterator.current());
            for (int i3 = 1; i3 < i2; i3++) {
                stringBuffer.append(characterIterator.next());
            }
        }
        return stringBuffer.toString();
    }

    private void initializeJapanesePhraseParamater() {
        loadJapaneseExtensions();
        loadHiragana();
    }

    private static boolean isKatakana(int i) {
        if (i < 12449 || i > 12542 || i == 12539) {
            return i >= 65382 && i <= 65439;
        }
        return true;
    }

    private void loadHiragana() {
        UnicodeSet unicodeSet = new UnicodeSet("[:Hiragana:]");
        unicodeSet.freeze();
        UnicodeSetIterator unicodeSetIterator = new UnicodeSetIterator(unicodeSet);
        while (unicodeSetIterator.next()) {
            this.fSkipSet.add(unicodeSetIterator.getString());
        }
    }

    private void loadJapaneseExtensions() {
        UResourceBundleIterator iterator = UResourceBundle.getBundleInstance(ICUData.ICU_BRKITR_BASE_NAME, "ja").get("extensions").getIterator();
        while (iterator.hasNext()) {
            this.fSkipSet.add(iterator.nextString());
        }
    }

    @Override // com.ibm.icu.impl.breakiter.DictionaryBreakEngine
    public int divideUpDictionaryRange(CharacterIterator characterIterator, int i, int i2, DictionaryBreakEngine.DequeI dequeI, boolean z) {
        StringCharacterIterator stringCharacterIterator;
        int i3;
        int i4;
        int i5;
        int i6;
        int[] iArr;
        int i7;
        int[] iArr2;
        int katakanaCost;
        int i8 = 0;
        if (i >= i2) {
            return 0;
        }
        characterIterator.setIndex(i);
        int[] iArr3 = new int[(i2 - i) + 1];
        StringBuffer stringBuffer = new StringBuffer("");
        characterIterator.setIndex(i);
        while (characterIterator.getIndex() < i2) {
            stringBuffer.append(characterIterator.current());
            characterIterator.next();
        }
        String string = stringBuffer.toString();
        if (Normalizer.quickCheck(string, Normalizer.NFKC) == Normalizer.YES || Normalizer.isNormalized(string, Normalizer.NFKC, 0)) {
            stringCharacterIterator = new StringCharacterIterator(string);
            iArr3[0] = 0;
            int iCharCount = 0;
            i3 = 0;
            while (iCharCount < string.length()) {
                iCharCount += Character.charCount(string.codePointAt(iCharCount));
                i3++;
                iArr3[i3] = iCharCount;
            }
        } else {
            String strNormalize = Normalizer.normalize(string, Normalizer.NFKC);
            stringCharacterIterator = new StringCharacterIterator(strNormalize);
            iArr3 = new int[strNormalize.length() + 1];
            Normalizer normalizer = new Normalizer(string, Normalizer.NFKC, 0);
            iArr3[0] = 0;
            i3 = 0;
            int index = 0;
            while (index < normalizer.endIndex()) {
                normalizer.next();
                i3++;
                index = normalizer.getIndex();
                iArr3[i3] = index;
            }
        }
        StringCharacterIterator stringCharacterIterator2 = stringCharacterIterator;
        if (Boolean.parseBoolean(ICUConfig.get("com.ibm.icu.impl.breakiter.useMLPhraseBreaking", "false")) && z && this.isCj) {
            return this.fMlBreakEngine.divideUpRange(characterIterator, i, i2, stringCharacterIterator2, i3, iArr3, dequeI);
        }
        int[] iArr4 = iArr3;
        int i9 = i3;
        int i10 = i9 + 1;
        int[] iArr5 = new int[i10];
        iArr5[0] = 0;
        int i11 = 1;
        while (true) {
            i4 = Integer.MAX_VALUE;
            if (i11 > i9) {
                break;
            }
            iArr5[i11] = Integer.MAX_VALUE;
            i11++;
        }
        int[] iArr6 = new int[i10];
        for (int i12 = 0; i12 <= i9; i12++) {
            iArr6[i12] = -1;
        }
        int[] iArr7 = new int[i9];
        int[] iArr8 = iArr6;
        int[] iArr9 = new int[i9];
        stringCharacterIterator2.setIndex(0);
        int i13 = 0;
        boolean z2 = false;
        while (i8 < i9) {
            int index2 = stringCharacterIterator2.getIndex();
            int i14 = i8;
            if (iArr5[i14] == i4) {
                i7 = i10;
                iArr2 = iArr5;
                iArr = iArr8;
            } else {
                int i15 = i14 + 20 < i9 ? 20 : i9 - i14;
                int[] iArr10 = new int[1];
                iArr = iArr8;
                int i16 = i15;
                int[] iArr11 = iArr5;
                int i17 = i15;
                i7 = i10;
                iArr2 = iArr11;
                this.fDictionary.matches(stringCharacterIterator2, i17, iArr9, iArr10, i16, iArr7);
                int i18 = iArr10[0];
                stringCharacterIterator2.setIndex(index2);
                if ((i18 == 0 || iArr9[0] != 1) && CharacterIteration.current32(stringCharacterIterator2) != Integer.MAX_VALUE && !this.fHangulWordSet.contains(CharacterIteration.current32(stringCharacterIterator2))) {
                    iArr7[i18] = 255;
                    iArr9[i18] = 1;
                    i18++;
                }
                for (int i19 = 0; i19 < i18; i19++) {
                    int i20 = iArr2[i14] + iArr7[i19];
                    int i21 = iArr9[i19];
                    if (i20 < iArr2[i21 + i14]) {
                        iArr2[i21 + i14] = i20;
                        iArr[iArr9[i19] + i14] = i14;
                    }
                }
                boolean zIsKatakana = isKatakana(CharacterIteration.current32(stringCharacterIterator2));
                if (!z2 && zIsKatakana) {
                    int i22 = i14 + 1;
                    CharacterIteration.next32(stringCharacterIterator2);
                    while (i22 < i9 && i22 - i14 < 20 && isKatakana(CharacterIteration.current32(stringCharacterIterator2))) {
                        CharacterIteration.next32(stringCharacterIterator2);
                        i22++;
                    }
                    int i23 = i22 - i14;
                    if (i23 < 20 && (katakanaCost = iArr2[i14] + getKatakanaCost(i23)) < iArr2[i22]) {
                        iArr2[i22] = katakanaCost;
                        iArr[i22] = i14;
                    }
                }
                z2 = zIsKatakana;
            }
            stringCharacterIterator2.setIndex(index2);
            CharacterIteration.next32(stringCharacterIterator2);
            i10 = i7;
            i8 = i14 + 1;
            iArr5 = iArr2;
            iArr8 = iArr;
            i4 = Integer.MAX_VALUE;
        }
        int[] iArr12 = iArr8;
        int[] iArr13 = new int[i10];
        if (iArr5[i9] == Integer.MAX_VALUE) {
            iArr13[0] = i9;
            i5 = 1;
        } else if (z) {
            iArr13[0] = i9;
            int i24 = iArr12[i9];
            i5 = 1;
            while (i24 > 0) {
                int i25 = i13;
                int iOffsetByCodePoints = string.offsetByCodePoints(i25, i24);
                String patternFromText = getPatternFromText(stringCharacterIterator2, stringBuffer, iOffsetByCodePoints, string.offsetByCodePoints(i25, i9) - iOffsetByCodePoints);
                stringCharacterIterator2.setIndex(iOffsetByCodePoints);
                if (!this.fSkipSet.contains(patternFromText) && (!isKatakana(CharacterIteration.current32(stringCharacterIterator2)) || !isKatakana(CharacterIteration.previous32(stringCharacterIterator2)))) {
                    iArr13[i5] = i24;
                    i5++;
                }
                int i26 = i24;
                i24 = iArr12[i24];
                i9 = i26;
                i13 = 0;
            }
        } else {
            i5 = 0;
            for (int i27 = i9; i27 > 0; i27 = iArr12[i27]) {
                iArr13[i5] = i27;
                i5++;
            }
            Assert.assrt(iArr12[iArr13[i5 + (-1)]] == 0);
        }
        if (dequeI.size() == 0 || dequeI.peek() < i) {
            i6 = 0;
            iArr13[i5] = 0;
            i5++;
        } else {
            i6 = 0;
        }
        int i28 = i5 - 1;
        int i29 = -1;
        while (i28 >= 0) {
            int i30 = iArr4[iArr13[i28]] + i;
            characterIterator.setIndex(i30);
            if (i30 > i29 && (i30 != i || (z && i30 > 0 && this.fClosePunctuationSet.contains(CharacterIteration.previous32(characterIterator))))) {
                dequeI.push(iArr4[iArr13[i28]] + i);
                i6++;
            }
            i28--;
            i29 = i30;
        }
        if (!dequeI.isEmpty() && dequeI.peek() == i2) {
            if (z) {
                characterIterator.setIndex(i2);
                int iCurrent32 = CharacterIteration.current32(characterIterator);
                if (iCurrent32 != Integer.MAX_VALUE && !this.fDigitOrOpenPunctuationOrAlphabetSet.contains(iCurrent32)) {
                    dequeI.pop();
                }
            } else {
                dequeI.pop();
            }
            i6--;
        }
        if (!dequeI.isEmpty()) {
            characterIterator.setIndex(dequeI.peek());
        }
        return i6;
    }

    public boolean equals(Object obj) {
        if (obj instanceof CjkBreakEngine) {
            return this.fSet.equals(((CjkBreakEngine) obj).fSet);
        }
        return false;
    }

    public int hashCode() {
        return getClass().hashCode();
    }
}
