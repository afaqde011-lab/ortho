package com.ibm.icu.impl;

import com.ibm.icu.lang.UCharacter;
import com.ibm.icu.lang.UCharacterEnums;
import com.ibm.icu.text.UnicodeSet;
import java.io.IOException;
import java.util.Locale;
import java.util.MissingResourceException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class UCharacterName {
    static final int EXTENDED_CATEGORY_ = 33;
    private static final String FILE_NAME_ = "unames.icu";
    private static final int GROUP_MASK_ = 31;
    private static final int GROUP_SHIFT_ = 5;
    public static final UCharacterName INSTANCE;
    private static final int LEAD_SURROGATE_ = 31;
    public static final int LINES_PER_GROUP_ = 32;
    private static final int NON_CHARACTER_ = 30;
    private static final int OFFSET_HIGH_OFFSET_ = 1;
    private static final int OFFSET_LOW_OFFSET_ = 2;
    private static final int SINGLE_NIBBLE_MAX_ = 11;
    private static final int TRAIL_SURROGATE_ = 32;
    private static final String[] TYPE_NAMES_;
    private static final String UNKNOWN_TYPE_NAME_ = "unknown";
    private AlgorithmName[] m_algorithm_;
    private char[] m_groupinfo_;
    private byte[] m_groupstring_;
    private int m_maxISOCommentLength_;
    private int m_maxNameLength_;
    private byte[] m_tokenstring_;
    private char[] m_tokentable_;
    public int m_groupcount_ = 0;
    int m_groupsize_ = 0;
    private char[] m_groupoffsets_ = new char[33];
    private char[] m_grouplengths_ = new char[33];
    private int[] m_nameSet_ = new int[8];
    private int[] m_ISOCommentSet_ = new int[8];
    private StringBuffer m_utilStringBuffer_ = new StringBuffer();
    private int[] m_utilIntBuffer_ = new int[2];

    static final class AlgorithmName {
        static final int TYPE_0_ = 0;
        static final int TYPE_1_ = 1;
        private char[] m_factor_;
        private byte[] m_factorstring_;
        private String m_prefix_;
        private int m_rangeend_;
        private int m_rangestart_;
        private byte m_type_;
        private byte m_variant_;
        private StringBuffer m_utilStringBuffer_ = new StringBuffer();
        private int[] m_utilIntBuffer_ = new int[256];

        AlgorithmName() {
        }

        private boolean compareFactorString(int[] iArr, int i, String str, int i2) {
            int length = this.m_factor_.length;
            if (iArr == null || i != length) {
                return false;
            }
            int i3 = length - 1;
            int iSkipNullTermByteSubString = 0;
            for (int i4 = 0; i4 <= i3; i4++) {
                char c = this.m_factor_[i4];
                iSkipNullTermByteSubString = UCharacterUtility.skipNullTermByteSubString(this.m_factorstring_, iSkipNullTermByteSubString, iArr[i4]);
                i2 = UCharacterUtility.compareNullTermByteSubString(str, this.m_factorstring_, i2, iSkipNullTermByteSubString);
                if (i2 < 0) {
                    return false;
                }
                if (i4 != i3) {
                    iSkipNullTermByteSubString = UCharacterUtility.skipNullTermByteSubString(this.m_factorstring_, iSkipNullTermByteSubString, c - iArr[i4]);
                }
            }
            return i2 == str.length();
        }

        private String getFactorString(int[] iArr, int i) {
            String string;
            int length = this.m_factor_.length;
            if (iArr == null || i != length) {
                return null;
            }
            synchronized (this.m_utilStringBuffer_) {
                this.m_utilStringBuffer_.setLength(0);
                int i2 = length - 1;
                int nullTermByteSubString = 0;
                for (int i3 = 0; i3 <= i2; i3++) {
                    char c = this.m_factor_[i3];
                    nullTermByteSubString = UCharacterUtility.getNullTermByteSubString(this.m_utilStringBuffer_, this.m_factorstring_, UCharacterUtility.skipNullTermByteSubString(this.m_factorstring_, nullTermByteSubString, iArr[i3]));
                    if (i3 != i2) {
                        nullTermByteSubString = UCharacterUtility.skipNullTermByteSubString(this.m_factorstring_, nullTermByteSubString, (c - iArr[i3]) - 1);
                    }
                }
                string = this.m_utilStringBuffer_.toString();
            }
            return string;
        }

        int add(int[] iArr, int i) {
            int iAdd = UCharacterName.add(iArr, this.m_prefix_);
            byte b = this.m_type_;
            if (b == 0) {
                iAdd += this.m_variant_;
            } else if (b == 1) {
                for (int i2 = this.m_variant_ - 1; i2 > 0; i2--) {
                    int length = 0;
                    int nullTermByteSubString = 0;
                    for (int i3 = this.m_factor_[i2]; i3 > 0; i3--) {
                        synchronized (this.m_utilStringBuffer_) {
                            this.m_utilStringBuffer_.setLength(0);
                            nullTermByteSubString = UCharacterUtility.getNullTermByteSubString(this.m_utilStringBuffer_, this.m_factorstring_, nullTermByteSubString);
                            UCharacterName.add(iArr, this.m_utilStringBuffer_);
                            if (this.m_utilStringBuffer_.length() > length) {
                                length = this.m_utilStringBuffer_.length();
                            }
                        }
                    }
                    iAdd += length;
                }
            }
            return iAdd > i ? iAdd : i;
        }

        void appendName(int i, StringBuffer stringBuffer) {
            stringBuffer.append(this.m_prefix_);
            byte b = this.m_type_;
            if (b == 0) {
                stringBuffer.append(Utility.hex(i, this.m_variant_));
                return;
            }
            if (b != 1) {
                return;
            }
            int i2 = i - this.m_rangestart_;
            int[] iArr = this.m_utilIntBuffer_;
            synchronized (iArr) {
                for (int i3 = this.m_variant_ - 1; i3 > 0; i3--) {
                    int i4 = this.m_factor_[i3] & 255;
                    iArr[i3] = i2 % i4;
                    i2 /= i4;
                }
                iArr[0] = i2;
                stringBuffer.append(getFactorString(iArr, this.m_variant_));
            }
        }

        boolean contains(int i) {
            return this.m_rangestart_ <= i && i <= this.m_rangeend_;
        }

        int getChar(String str) {
            int length = this.m_prefix_.length();
            if (str.length() >= length && this.m_prefix_.equals(str.substring(0, length))) {
                byte b = this.m_type_;
                if (b == 0) {
                    try {
                        int i = Integer.parseInt(str.substring(length), 16);
                        if (this.m_rangestart_ <= i && i <= this.m_rangeend_) {
                            return i;
                        }
                    } catch (NumberFormatException unused) {
                    }
                } else if (b == 1) {
                    for (int i2 = this.m_rangestart_; i2 <= this.m_rangeend_; i2++) {
                        int i3 = i2 - this.m_rangestart_;
                        int[] iArr = this.m_utilIntBuffer_;
                        synchronized (iArr) {
                            for (int i4 = this.m_variant_ - 1; i4 > 0; i4--) {
                                int i5 = this.m_factor_[i4] & 255;
                                iArr[i4] = i3 % i5;
                                i3 /= i5;
                            }
                            iArr[0] = i3;
                            if (compareFactorString(iArr, this.m_variant_, str, length)) {
                                return i2;
                            }
                        }
                    }
                }
            }
            return -1;
        }

        boolean setFactor(char[] cArr) {
            if (cArr.length != this.m_variant_) {
                return false;
            }
            this.m_factor_ = cArr;
            return true;
        }

        boolean setFactorString(byte[] bArr) {
            this.m_factorstring_ = bArr;
            return true;
        }

        boolean setInfo(int i, int i2, byte b, byte b2) {
            if (i < 0 || i > i2 || i2 > 1114111) {
                return false;
            }
            if (b != 0 && b != 1) {
                return false;
            }
            this.m_rangestart_ = i;
            this.m_rangeend_ = i2;
            this.m_type_ = b;
            this.m_variant_ = b2;
            return true;
        }

        boolean setPrefix(String str) {
            if (str == null || str.length() <= 0) {
                return false;
            }
            this.m_prefix_ = str;
            return true;
        }
    }

    static {
        try {
            INSTANCE = new UCharacterName();
            TYPE_NAMES_ = new String[]{"unassigned", "uppercase letter", "lowercase letter", "titlecase letter", "modifier letter", "other letter", "non spacing mark", "enclosing mark", "combining spacing mark", "decimal digit number", "letter number", "other number", "space separator", "line separator", "paragraph separator", "control", "format", "private use area", "surrogate", "dash punctuation", "start punctuation", "end punctuation", "connector punctuation", "other punctuation", "math symbol", "currency symbol", "modifier symbol", "other symbol", "initial punctuation", "final punctuation", "noncharacter", "lead surrogate", "trail surrogate"};
        } catch (IOException unused) {
            throw new MissingResourceException("Could not construct UCharacterName. Missing unames.icu", "", "");
        }
    }

    private UCharacterName() throws IOException {
        new UCharacterNameReader(ICUBinary.getRequiredData(FILE_NAME_)).read(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int add(int[] iArr, String str) {
        int length = str.length();
        for (int i = length - 1; i >= 0; i--) {
            add(iArr, str.charAt(i));
        }
        return length;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int add(int[] iArr, StringBuffer stringBuffer) {
        int length = stringBuffer.length();
        for (int i = length - 1; i >= 0; i--) {
            add(iArr, stringBuffer.charAt(i));
        }
        return length;
    }

    private static void add(int[] iArr, char c) {
        int i = c >>> 5;
        iArr[i] = (1 << (c & 31)) | iArr[i];
    }

    private int addAlgorithmName(int i) {
        for (int length = this.m_algorithm_.length - 1; length >= 0; length--) {
            int iAdd = this.m_algorithm_[length].add(this.m_nameSet_, i);
            if (iAdd > i) {
                i = iAdd;
            }
        }
        return i;
    }

    private int addExtendedName(int i) {
        for (int length = TYPE_NAMES_.length - 1; length >= 0; length--) {
            int iAdd = add(this.m_nameSet_, TYPE_NAMES_[length]) + 9;
            if (iAdd > i) {
                i = iAdd;
            }
        }
        return i;
    }

    private void addGroupName(int i) {
        char[] cArr = new char[34];
        char[] cArr2 = new char[34];
        byte[] bArr = new byte[this.m_tokentable_.length];
        int i2 = 0;
        for (int i3 = 0; i3 < this.m_groupcount_; i3++) {
            int groupLengths = getGroupLengths(i3, cArr, cArr2);
            for (int i4 = 0; i4 < 32; i4++) {
                int i5 = cArr[i4] + groupLengths;
                char c = cArr2[i4];
                if (c != 0) {
                    int[] iArrAddGroupName = addGroupName(i5, c, bArr, this.m_nameSet_);
                    int i6 = iArrAddGroupName[0];
                    if (i6 > i) {
                        i = i6;
                    }
                    int i7 = iArrAddGroupName[1];
                    int i8 = i5 + i7;
                    if (i7 < c) {
                        int i9 = c - i7;
                        int[] iArrAddGroupName2 = addGroupName(i8, i9, bArr, this.m_nameSet_);
                        int i10 = iArrAddGroupName2[0];
                        if (i10 > i) {
                            i = i10;
                        }
                        int i11 = iArrAddGroupName2[1];
                        int i12 = i8 + i11;
                        if (i11 < i9) {
                            int i13 = i9 - i11;
                            if (addGroupName(i12, i13, bArr, this.m_ISOCommentSet_)[1] > i2) {
                                i2 = i13;
                            }
                        }
                    }
                }
            }
        }
        this.m_maxISOCommentLength_ = i2;
        this.m_maxNameLength_ = i;
    }

    private int[] addGroupName(int i, int i2, byte[] bArr, int[] iArr) {
        int i3 = 0;
        int i4 = 0;
        while (i3 < i2) {
            byte[] bArr2 = this.m_groupstring_;
            char c = (char) (bArr2[i + i3] & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED);
            int i5 = i3 + 1;
            if (c == ';') {
                i3 = i5;
                break;
            }
            char[] cArr = this.m_tokentable_;
            if (c >= cArr.length) {
                add(iArr, c);
            } else {
                char c2 = cArr[c & 255];
                if (c2 == 65534) {
                    c = (char) ((bArr2[i5 + i] & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED) | (c << '\b'));
                    c2 = cArr[c];
                    i5 = i3 + 2;
                }
                if (c2 == 65535) {
                    add(iArr, c);
                } else {
                    byte bAdd = bArr[c];
                    if (bAdd == 0) {
                        synchronized (this.m_utilStringBuffer_) {
                            this.m_utilStringBuffer_.setLength(0);
                            UCharacterUtility.getNullTermByteSubString(this.m_utilStringBuffer_, this.m_tokenstring_, c2);
                            bAdd = (byte) add(iArr, this.m_utilStringBuffer_);
                        }
                        bArr[c] = bAdd;
                    }
                    i4 += bAdd;
                }
                i3 = i5;
            }
            i4++;
            i3 = i5;
        }
        int[] iArr2 = this.m_utilIntBuffer_;
        iArr2[0] = i4;
        iArr2[1] = i3;
        return iArr2;
    }

    private static boolean contains(int[] iArr, char c) {
        return (iArr[c >>> 5] & (1 << (c & 31))) != 0;
    }

    private void convert(int[] iArr, UnicodeSet unicodeSet) {
        unicodeSet.clear();
        if (initNameSetsLengths()) {
            for (char c = 255; c > 0; c = (char) (c - 1)) {
                if (contains(iArr, c)) {
                    unicodeSet.add(c);
                }
            }
        }
    }

    private String getAlgName(int i, int i2) {
        if (i2 != 0 && i2 != 2) {
            return null;
        }
        synchronized (this.m_utilStringBuffer_) {
            this.m_utilStringBuffer_.setLength(0);
            for (int length = this.m_algorithm_.length - 1; length >= 0; length--) {
                if (this.m_algorithm_[length].contains(i)) {
                    this.m_algorithm_[length].appendName(i, this.m_utilStringBuffer_);
                    return this.m_utilStringBuffer_.toString();
                }
            }
            return null;
        }
    }

    public static int getCodepointMSB(int i) {
        return i >> 5;
    }

    private static int getExtendedChar(String str, int i) {
        int iLastIndexOf;
        int i2;
        int i3;
        if (str.charAt(0) != '<') {
            return -2;
        }
        if (i == 2) {
            int length = str.length() - 1;
            if (str.charAt(length) == '>' && (iLastIndexOf = str.lastIndexOf(45)) >= 0 && (i3 = length - (i2 = iLastIndexOf + 1)) >= 1 && 8 >= i3) {
                try {
                    int i4 = Integer.parseInt(str.substring(i2, length), 16);
                    if (i4 >= 0 && 1114111 >= i4) {
                        int type = getType(i4);
                        String strSubstring = str.substring(1, iLastIndexOf);
                        int length2 = TYPE_NAMES_.length;
                        for (int i5 = 0; i5 < length2; i5++) {
                            if (strSubstring.compareTo(TYPE_NAMES_[i5]) == 0) {
                                if (type == i5) {
                                    return i4;
                                }
                            }
                        }
                    }
                } catch (NumberFormatException unused) {
                }
            }
        }
        return -1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v1, types: [char] */
    /* JADX WARN: Type inference failed for: r7v2, types: [int] */
    /* JADX WARN: Type inference failed for: r7v3, types: [int] */
    /* JADX WARN: Type inference failed for: r7v4, types: [int] */
    private int getGroupChar(int i, char[] cArr, String str, int i2) {
        int length = str.length();
        int i3 = i;
        int i4 = 0;
        while (true) {
            int i5 = -1;
            if (i4 > 32) {
                return -1;
            }
            char c = cArr[i4];
            if (i2 != 0) {
                if (i2 != 2) {
                    int i6 = i2 != 4 ? i2 : 2;
                    do {
                        int iSkipByteSubString = UCharacterUtility.skipByteSubString(this.m_groupstring_, i3, c, (byte) 59) + i3;
                        c -= iSkipByteSubString - i3;
                        i6--;
                        i3 = iSkipByteSubString;
                    } while (i6 > 0);
                }
            }
            int i7 = 0;
            int iCompareNullTermByteSubString = 0;
            while (i7 < c && iCompareNullTermByteSubString != i5 && iCompareNullTermByteSubString < length) {
                byte[] bArr = this.m_groupstring_;
                byte b = bArr[i3 + i7];
                int i8 = i7 + 1;
                char[] cArr2 = this.m_tokentable_;
                if (b >= cArr2.length) {
                    iCompareNullTermByteSubString = str.charAt(iCompareNullTermByteSubString) != (b & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED) ? i5 : iCompareNullTermByteSubString + 1;
                    i7 = i8;
                } else {
                    int i9 = b & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED;
                    int i10 = i5;
                    char c2 = cArr2[i9];
                    if (c2 == 65534) {
                        c2 = cArr2[(b << 8) | (bArr[i8 + i3] & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED)];
                        i7 += 2;
                    } else {
                        i7 = i8;
                    }
                    if (c2 == 65535) {
                        int i11 = iCompareNullTermByteSubString + 1;
                        if (str.charAt(iCompareNullTermByteSubString) != i9) {
                            i5 = i10;
                            iCompareNullTermByteSubString = i5;
                        } else {
                            iCompareNullTermByteSubString = i11;
                            i5 = i10;
                        }
                    } else {
                        iCompareNullTermByteSubString = UCharacterUtility.compareNullTermByteSubString(str, this.m_tokenstring_, iCompareNullTermByteSubString, c2);
                        i5 = i10;
                    }
                }
            }
            if (length == iCompareNullTermByteSubString && (i7 == c || this.m_groupstring_[i7 + i3] == 59)) {
                return i4;
            }
            i3 += c;
            i4++;
        }
    }

    private synchronized int getGroupChar(String str, int i) {
        for (int i2 = 0; i2 < this.m_groupcount_; i2++) {
            int groupChar = getGroupChar(getGroupLengths(i2, this.m_groupoffsets_, this.m_grouplengths_), this.m_grouplengths_, str, i);
            if (groupChar != -1) {
                return (this.m_groupinfo_[i2 * this.m_groupsize_] << 5) | groupChar;
            }
        }
        return -1;
    }

    public static int getGroupLimit(int i) {
        return (i << 5) + 32;
    }

    public static int getGroupMin(int i) {
        return i << 5;
    }

    public static int getGroupMinFromCodepoint(int i) {
        return i & (-32);
    }

    public static int getGroupOffset(int i) {
        return i & 31;
    }

    private static int getType(int i) {
        if (UCharacterUtility.isNonCharacter(i)) {
            return 30;
        }
        int type = UCharacter.getType(i);
        if (type == 18) {
            return i <= 56319 ? 31 : 32;
        }
        return type;
    }

    private boolean initNameSetsLengths() {
        if (this.m_maxNameLength_ > 0) {
            return true;
        }
        for (int i = 18; i >= 0; i--) {
            add(this.m_nameSet_, "0123456789ABCDEF<>-".charAt(i));
        }
        int iAddAlgorithmName = addAlgorithmName(0);
        this.m_maxNameLength_ = iAddAlgorithmName;
        int iAddExtendedName = addExtendedName(iAddAlgorithmName);
        this.m_maxNameLength_ = iAddExtendedName;
        addGroupName(iAddExtendedName);
        return true;
    }

    public int getAlgorithmEnd(int i) {
        return this.m_algorithm_[i].m_rangeend_;
    }

    public int getAlgorithmLength() {
        return this.m_algorithm_.length;
    }

    public String getAlgorithmName(int i, int i2) {
        String string;
        synchronized (this.m_utilStringBuffer_) {
            this.m_utilStringBuffer_.setLength(0);
            this.m_algorithm_[i].appendName(i2, this.m_utilStringBuffer_);
            string = this.m_utilStringBuffer_.toString();
        }
        return string;
    }

    public int getAlgorithmStart(int i) {
        return this.m_algorithm_[i].m_rangestart_;
    }

    public int getCharFromName(int i, String str) {
        if (i >= 4 || str == null || str.length() == 0) {
            return -1;
        }
        int extendedChar = getExtendedChar(str.toLowerCase(Locale.ENGLISH), i);
        if (extendedChar >= -1) {
            return extendedChar;
        }
        String upperCase = str.toUpperCase(Locale.ENGLISH);
        if (i == 0 || i == 2) {
            AlgorithmName[] algorithmNameArr = this.m_algorithm_;
            for (int length = (algorithmNameArr != null ? algorithmNameArr.length : 0) - 1; length >= 0; length--) {
                int i2 = this.m_algorithm_[length].getChar(upperCase);
                if (i2 >= 0) {
                    return i2;
                }
            }
        }
        if (i != 2) {
            return getGroupChar(upperCase, i);
        }
        int groupChar = getGroupChar(upperCase, 0);
        return groupChar == -1 ? getGroupChar(upperCase, 3) : groupChar;
    }

    public void getCharNameCharacters(UnicodeSet unicodeSet) {
        convert(this.m_nameSet_, unicodeSet);
    }

    public String getExtendedName(int i) {
        String name = getName(i, 0);
        return name == null ? getExtendedOr10Name(i) : name;
    }

    public String getExtendedOr10Name(int i) {
        String string;
        int type = getType(i);
        String[] strArr = TYPE_NAMES_;
        String str = type >= strArr.length ? "unknown" : strArr[type];
        synchronized (this.m_utilStringBuffer_) {
            this.m_utilStringBuffer_.setLength(0);
            this.m_utilStringBuffer_.append('<');
            this.m_utilStringBuffer_.append(str);
            this.m_utilStringBuffer_.append('-');
            String upperCase = Integer.toHexString(i).toUpperCase(Locale.ENGLISH);
            for (int length = 4 - upperCase.length(); length > 0; length--) {
                this.m_utilStringBuffer_.append('0');
            }
            this.m_utilStringBuffer_.append(upperCase);
            this.m_utilStringBuffer_.append('>');
            string = this.m_utilStringBuffer_.toString();
        }
        return string;
    }

    public int getGroup(int i) {
        int i2 = this.m_groupcount_;
        int codepointMSB = getCodepointMSB(i);
        int i3 = 0;
        while (i3 < i2 - 1) {
            int i4 = (i3 + i2) >> 1;
            if (codepointMSB < getGroupMSB(i4)) {
                i2 = i4;
            } else {
                i3 = i4;
            }
        }
        return i3;
    }

    public int getGroupLengths(int i, char[] cArr, char[] cArr2) {
        int i2 = i * this.m_groupsize_;
        char[] cArr3 = this.m_groupinfo_;
        int i3 = UCharacterUtility.toInt(cArr3[i2 + 1], cArr3[i2 + 2]);
        int i4 = 0;
        cArr[0] = 0;
        byte b = 65535;
        while (i4 < 32) {
            byte b2 = this.m_groupstring_[i3];
            for (int i5 = 4; i5 >= 0; i5 -= 4) {
                byte b3 = (byte) ((b2 >> i5) & 15);
                if (b != 65535 || b3 <= 11) {
                    if (b != 65535) {
                        cArr2[i4] = (char) ((b | b3) + 12);
                    } else {
                        cArr2[i4] = (char) b3;
                    }
                    if (i4 < 32) {
                        cArr[i4 + 1] = (char) (cArr[i4] + cArr2[i4]);
                    }
                    i4++;
                    b = 65535;
                } else {
                    b = (char) ((b3 - 12) << 4);
                }
            }
            i3++;
        }
        return i3;
    }

    public int getGroupMSB(int i) {
        if (i >= this.m_groupcount_) {
            return -1;
        }
        return this.m_groupinfo_[i * this.m_groupsize_];
    }

    public synchronized String getGroupName(int i, int i2) {
        int codepointMSB = getCodepointMSB(i);
        int group = getGroup(i);
        if (codepointMSB != this.m_groupinfo_[this.m_groupsize_ * group]) {
            return null;
        }
        int i3 = i & 31;
        return getGroupName(getGroupLengths(group, this.m_groupoffsets_, this.m_grouplengths_) + this.m_groupoffsets_[i3], this.m_grouplengths_[i3], i2);
    }

    public String getGroupName(int i, int i2, int i3) {
        int i4 = 0;
        if (i3 != 0 && i3 != 2) {
            char[] cArr = this.m_tokentable_;
            if (59 >= cArr.length || cArr[59] == 65535) {
                int i5 = i3 == 4 ? 2 : i3;
                do {
                    int iSkipByteSubString = UCharacterUtility.skipByteSubString(this.m_groupstring_, i, i2, (byte) 59) + i;
                    i2 -= iSkipByteSubString - i;
                    i5--;
                    i = iSkipByteSubString;
                } while (i5 > 0);
            } else {
                i2 = 0;
            }
        }
        synchronized (this.m_utilStringBuffer_) {
            this.m_utilStringBuffer_.setLength(0);
            while (i4 < i2) {
                byte[] bArr = this.m_groupstring_;
                byte b = bArr[i + i4];
                int i6 = i4 + 1;
                char[] cArr2 = this.m_tokentable_;
                if (b < cArr2.length) {
                    int i7 = b & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED;
                    char c = cArr2[i7];
                    if (c == 65534) {
                        c = cArr2[(bArr[i6 + i] & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED) | (b << 8)];
                        i4 += 2;
                    } else {
                        i4 = i6;
                    }
                    if (c != 65535) {
                        UCharacterUtility.getNullTermByteSubString(this.m_utilStringBuffer_, this.m_tokenstring_, c);
                    } else if (b != 59) {
                        this.m_utilStringBuffer_.append((char) i7);
                    } else if (this.m_utilStringBuffer_.length() != 0 || i3 != 2) {
                        break;
                    }
                } else {
                    if (b == 59) {
                        break;
                    }
                    this.m_utilStringBuffer_.append((int) b);
                    i4 = i6;
                }
            }
            if (this.m_utilStringBuffer_.length() > 0) {
                return this.m_utilStringBuffer_.toString();
            }
            return null;
        }
    }

    public void getISOCommentCharacters(UnicodeSet unicodeSet) {
        convert(this.m_ISOCommentSet_, unicodeSet);
    }

    public int getMaxCharNameLength() {
        if (initNameSetsLengths()) {
            return this.m_maxNameLength_;
        }
        return 0;
    }

    public int getMaxISOCommentLength() {
        if (initNameSetsLengths()) {
            return this.m_maxISOCommentLength_;
        }
        return 0;
    }

    public String getName(int i, int i2) {
        if (i < 0 || i > 1114111 || i2 > 4) {
            return null;
        }
        String algName = getAlgName(i, i2);
        if (algName == null || algName.length() == 0) {
            return i2 == 2 ? getExtendedName(i) : getGroupName(i, i2);
        }
        return algName;
    }

    boolean setAlgorithm(AlgorithmName[] algorithmNameArr) {
        if (algorithmNameArr == null || algorithmNameArr.length == 0) {
            return false;
        }
        this.m_algorithm_ = algorithmNameArr;
        return true;
    }

    boolean setGroup(char[] cArr, byte[] bArr) {
        if (cArr == null || bArr == null || cArr.length <= 0 || bArr.length <= 0) {
            return false;
        }
        this.m_groupinfo_ = cArr;
        this.m_groupstring_ = bArr;
        return true;
    }

    boolean setGroupCountSize(int i, int i2) {
        if (i <= 0 || i2 <= 0) {
            return false;
        }
        this.m_groupcount_ = i;
        this.m_groupsize_ = i2;
        return true;
    }

    boolean setToken(char[] cArr, byte[] bArr) {
        if (cArr == null || bArr == null || cArr.length <= 0 || bArr.length <= 0) {
            return false;
        }
        this.m_tokentable_ = cArr;
        this.m_tokenstring_ = bArr;
        return true;
    }
}
