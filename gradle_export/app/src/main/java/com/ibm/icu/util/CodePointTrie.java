package com.ibm.icu.util;

import androidx.core.view.PointerIconCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.ibm.icu.impl.ICUBinary;
import com.ibm.icu.impl.Normalizer2Impl;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes5.dex */
public abstract class CodePointTrie extends CodePointMap {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int ASCII_LIMIT = 128;
    private static final int BMP_INDEX_LENGTH = 1024;
    static final int CP_PER_INDEX_2_ENTRY = 512;
    private static final int ERROR_VALUE_NEG_DATA_OFFSET = 1;
    static final int FAST_DATA_BLOCK_LENGTH = 64;
    private static final int FAST_DATA_MASK = 63;
    static final int FAST_SHIFT = 6;
    private static final int HIGH_VALUE_NEG_DATA_OFFSET = 2;
    static final int INDEX_2_BLOCK_LENGTH = 32;
    static final int INDEX_2_MASK = 31;
    static final int INDEX_3_BLOCK_LENGTH = 32;
    private static final int INDEX_3_MASK = 31;
    private static final int MAX_UNICODE = 1114111;
    static final int NO_DATA_NULL_OFFSET = 1048575;
    static final int NO_INDEX3_NULL_OFFSET = 32767;
    private static final int OMITTED_BMP_INDEX_1_LENGTH = 4;
    private static final int OPTIONS_DATA_LENGTH_MASK = 61440;
    private static final int OPTIONS_DATA_NULL_OFFSET_MASK = 3840;
    private static final int OPTIONS_RESERVED_MASK = 56;
    private static final int OPTIONS_VALUE_BITS_MASK = 7;
    private static final int SHIFT_1 = 14;
    static final int SHIFT_1_2 = 5;
    private static final int SHIFT_2 = 9;
    static final int SHIFT_2_3 = 5;
    static final int SHIFT_3 = 4;
    static final int SMALL_DATA_BLOCK_LENGTH = 16;
    static final int SMALL_DATA_MASK = 15;
    private static final int SMALL_INDEX_LENGTH = 64;
    static final int SMALL_LIMIT = 4096;
    private static final int SMALL_MAX = 4095;
    private final int[] ascii;

    @Deprecated
    protected final Data data;

    @Deprecated
    protected final int dataLength;
    private final int dataNullOffset;

    @Deprecated
    protected final int highStart;
    private final char[] index;
    private final int index3NullOffset;
    private final int nullValue;

    public enum Type {
        FAST,
        SMALL
    }

    public enum ValueWidth {
        BITS_16,
        BITS_32,
        BITS_8
    }

    @Deprecated
    protected abstract int cpIndex(int i);

    public abstract Type getType();

    /* synthetic */ CodePointTrie(char[] cArr, Data data, int i, int i2, int i3, AnonymousClass1 anonymousClass1) {
        this(cArr, data, i, i2, i3);
    }

    private CodePointTrie(char[] cArr, Data data, int i, int i2, int i3) {
        this.ascii = new int[128];
        this.index = cArr;
        this.data = data;
        this.dataLength = data.getDataLength();
        this.highStart = i;
        this.index3NullOffset = i2;
        this.dataNullOffset = i3;
        for (int i4 = 0; i4 < 128; i4++) {
            this.ascii[i4] = data.getFromIndex(i4);
        }
        int i5 = this.dataLength;
        this.nullValue = data.getFromIndex(i3 >= i5 ? i5 - 2 : i3);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x00aa A[Catch: all -> 0x0138, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:53:0x00b9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:54:0x00bb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x00bd A[Catch: all -> 0x0138, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x00c5 A[Catch: all -> 0x0138, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:58:0x00ce A[Catch: all -> 0x0138, TRY_LEAVE, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x00da A[Catch: all -> 0x0138, TRY_ENTER, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x00e2 A[Catch: all -> 0x0138, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:65:0x00ee A[Catch: all -> 0x0138, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x00f4 A[Catch: all -> 0x0138, TRY_LEAVE, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:69:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:72:0x0109 A[Catch: all -> 0x0138, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:73:0x010f A[Catch: all -> 0x0138, TRY_LEAVE, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0118 A[Catch: all -> 0x0138, TRY_ENTER, TryCatch #0 {all -> 0x0138, blocks: (B:3:0x0004, B:5:0x000c, B:17:0x002f, B:20:0x0050, B:24:0x005d, B:28:0x0066, B:33:0x0076, B:41:0x0084, B:43:0x0098, B:44:0x009a, B:49:0x00a4, B:51:0x00aa, B:55:0x00bd, B:57:0x00c5, B:58:0x00ce, B:61:0x00da, B:62:0x00e1, B:63:0x00e2, B:65:0x00ee, B:66:0x00f4, B:70:0x0101, B:72:0x0109, B:73:0x010f, B:76:0x0118, B:77:0x011f, B:45:0x009c, B:47:0x00a0, B:48:0x00a3, B:78:0x0120, B:79:0x0127, B:80:0x0128, B:81:0x012f, B:29:0x0069, B:30:0x0070, B:31:0x0071, B:32:0x0074, B:21:0x0053, B:22:0x005a, B:23:0x005b, B:10:0x001b, B:11:0x0022, B:12:0x0023, B:14:0x0027, B:16:0x002c, B:15:0x002a, B:82:0x0130, B:83:0x0137), top: B:87:0x0004 }] */
    public static CodePointTrie fromBinary(Type type, ValueWidth valueWidth, ByteBuffer byteBuffer) {
        Type type2;
        ValueWidth valueWidth2;
        int i;
        int i2;
        char[] chars;
        int i3;
        char[] chars2;
        CodePointTrie small16;
        int[] ints;
        CodePointTrie small32;
        byte[] bytes;
        CodePointTrie small8;
        ByteOrder byteOrderOrder = byteBuffer.order();
        try {
            if (byteBuffer.remaining() < 16) {
                throw new ICUUncheckedIOException("Buffer too short for a CodePointTrie header");
            }
            int i4 = byteBuffer.getInt();
            if (i4 == 862548564) {
                byteBuffer.order(byteOrderOrder == ByteOrder.BIG_ENDIAN ? ByteOrder.LITTLE_ENDIAN : ByteOrder.BIG_ENDIAN);
            } else if (i4 != 1416784179) {
                throw new ICUUncheckedIOException("Buffer does not contain a serialized CodePointTrie");
            }
            char c = byteBuffer.getChar();
            char c2 = byteBuffer.getChar();
            char c3 = byteBuffer.getChar();
            char c4 = byteBuffer.getChar();
            char c5 = byteBuffer.getChar();
            char c6 = byteBuffer.getChar();
            int i5 = (c >> 6) & 3;
            if (i5 == 0) {
                type2 = Type.FAST;
            } else {
                if (i5 != 1) {
                    throw new ICUUncheckedIOException("CodePointTrie data header has an unsupported type");
                }
                type2 = Type.SMALL;
            }
            int i6 = c & 7;
            if (i6 == 0) {
                valueWidth2 = ValueWidth.BITS_16;
            } else if (i6 == 1) {
                valueWidth2 = ValueWidth.BITS_32;
            } else {
                if (i6 != 2) {
                    throw new ICUUncheckedIOException("CodePointTrie data header has an unsupported value width");
                }
                valueWidth2 = ValueWidth.BITS_8;
            }
            if ((c & '8') != 0) {
                throw new ICUUncheckedIOException("CodePointTrie data header has unsupported options");
            }
            if (type == null) {
                type = type2;
            }
            if (valueWidth == null) {
                valueWidth = valueWidth2;
            }
            if (type != type2 || valueWidth != valueWidth2) {
                throw new ICUUncheckedIOException("CodePointTrie data header has a different type or value width than required");
            }
            int i7 = c3 | ((OPTIONS_DATA_LENGTH_MASK & c) << 4);
            int i8 = ((c & 3840) << 8) | c5;
            int i9 = c6 << '\t';
            int i10 = c2 * 2;
            if (valueWidth != ValueWidth.BITS_16) {
                if (valueWidth == ValueWidth.BITS_32) {
                    i2 = i7 * 4;
                } else {
                    i = i10 + i7;
                }
                if (byteBuffer.remaining() >= i) {
                    throw new ICUUncheckedIOException("Buffer too short for the CodePointTrie data");
                }
                chars = ICUBinary.getChars(byteBuffer, c2, 0);
                i3 = AnonymousClass1.$SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[valueWidth.ordinal()];
                if (i3 != 1) {
                    chars2 = ICUBinary.getChars(byteBuffer, i7, 0);
                    if (type == Type.FAST) {
                        small16 = new Fast16(chars, chars2, i9, c4, i8);
                    } else {
                        small16 = new Small16(chars, chars2, i9, c4, i8);
                    }
                    byteBuffer.order(byteOrderOrder);
                    return small16;
                }
                if (i3 != 2) {
                    ints = ICUBinary.getInts(byteBuffer, i7, 0);
                    if (type == Type.FAST) {
                        small32 = new Fast32(chars, ints, i9, c4, i8);
                    } else {
                        small32 = new Small32(chars, ints, i9, c4, i8);
                    }
                    byteBuffer.order(byteOrderOrder);
                    return small32;
                }
                if (i3 == 3) {
                    throw new AssertionError("should be unreachable");
                }
                bytes = ICUBinary.getBytes(byteBuffer, i7, 0);
                if (type == Type.FAST) {
                    small8 = new Fast8(chars, bytes, i9, c4, i8);
                } else {
                    small8 = new Small8(chars, bytes, i9, c4, i8);
                }
                byteBuffer.order(byteOrderOrder);
                return small8;
            }
            i2 = i7 * 2;
            i = i10 + i2;
            if (byteBuffer.remaining() >= i) {
                throw new ICUUncheckedIOException("Buffer too short for the CodePointTrie data");
            }
            chars = ICUBinary.getChars(byteBuffer, c2, 0);
            i3 = AnonymousClass1.$SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[valueWidth.ordinal()];
            if (i3 != 1) {
                chars2 = ICUBinary.getChars(byteBuffer, i7, 0);
                if (type == Type.FAST) {
                    small16 = new Fast16(chars, chars2, i9, c4, i8);
                } else {
                    small16 = new Small16(chars, chars2, i9, c4, i8);
                }
                byteBuffer.order(byteOrderOrder);
                return small16;
            }
            if (i3 != 2) {
                ints = ICUBinary.getInts(byteBuffer, i7, 0);
                if (type == Type.FAST) {
                    small32 = new Fast32(chars, ints, i9, c4, i8);
                } else {
                    small32 = new Small32(chars, ints, i9, c4, i8);
                }
                byteBuffer.order(byteOrderOrder);
                return small32;
            }
            if (i3 == 3) {
                throw new AssertionError("should be unreachable");
            }
            bytes = ICUBinary.getBytes(byteBuffer, i7, 0);
            if (type == Type.FAST) {
                small8 = new Fast8(chars, bytes, i9, c4, i8);
            } else {
                small8 = new Small8(chars, bytes, i9, c4, i8);
            }
            byteBuffer.order(byteOrderOrder);
            return small8;
        } catch (Throwable th) {
            byteBuffer.order(byteOrderOrder);
            throw th;
        }
    }

    /* JADX INFO: renamed from: com.ibm.icu.util.CodePointTrie$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth;

        static {
            int[] iArr = new int[ValueWidth.values().length];
            $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth = iArr;
            try {
                iArr[ValueWidth.BITS_16.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[ValueWidth.BITS_32.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$ibm$icu$util$CodePointTrie$ValueWidth[ValueWidth.BITS_8.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public final ValueWidth getValueWidth() {
        return this.data.getValueWidth();
    }

    @Override // com.ibm.icu.util.CodePointMap
    public int get(int i) {
        return this.data.getFromIndex(cpIndex(i));
    }

    public final int asciiGet(int i) {
        return this.ascii[i];
    }

    private static final int maybeFilterValue(int i, int i2, int i3, CodePointMap.ValueFilter valueFilter) {
        if (i == i2) {
            return i3;
        }
        return valueFilter != null ? valueFilter.apply(i) : i;
    }

    /* JADX WARN: Code duplicated, block: B:109:0x016d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x017f  */
    /* JADX WARN: Code duplicated, block: B:96:0x0182  */
    /* JADX WARN: Code duplicated, block: B:99:0x0189 A[LOOP:0: B:18:0x003e->B:99:0x0189, LOOP_END] */
    @Override // com.ibm.icu.util.CodePointMap
    public final boolean getRange(int i, CodePointMap.ValueFilter valueFilter, CodePointMap.Range range) {
        char c;
        boolean z;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        if (i < 0 || 1114111 < i) {
            return false;
        }
        boolean z2 = true;
        if (i >= this.highStart) {
            int fromIndex = this.data.getFromIndex(this.dataLength - 2);
            if (valueFilter != null) {
                fromIndex = valueFilter.apply(fromIndex);
            }
            range.set(i, 1114111, fromIndex);
            return true;
        }
        int iApply = this.nullValue;
        if (valueFilter != null) {
            iApply = valueFilter.apply(iApply);
        }
        Type type = getType();
        int i8 = i;
        char c2 = 65535;
        boolean z3 = false;
        int iMaybeFilterValue = 0;
        int i9 = -1;
        int i10 = 0;
        while (true) {
            if (i8 <= 65535 && (type == Type.FAST || i8 <= 4095)) {
                int i11 = i8 >> 6;
                i4 = 64;
                z = z2;
                i3 = type == Type.FAST ? 1024 : 64;
                i2 = i11;
                c = 0;
            } else {
                int i12 = i8 >> 14;
                int i13 = type == Type.FAST ? i12 + PointerIconCompat.TYPE_GRAB : i12 + 64;
                char[] cArr = this.index;
                c = cArr[cArr[i13] + ((i8 >> 9) & 31)];
                if (c == c2) {
                    z = z2;
                    if (i8 - i >= 512) {
                        i8 += 512;
                        i9 = i9;
                    }
                    if (i8 >= this.highStart) {
                        if (maybeFilterValue(this.data.getFromIndex(this.dataLength - 2), this.nullValue, iApply, valueFilter) != iMaybeFilterValue) {
                            i5 = i8 - 1;
                        } else {
                            i5 = 1114111;
                        }
                        range.set(i, i5, iMaybeFilterValue);
                        return z;
                    }
                    z2 = z;
                    i9 = i9;
                } else {
                    z = z2;
                }
                if (c == this.index3NullOffset) {
                    if (!z3) {
                        i10 = this.nullValue;
                        iMaybeFilterValue = iApply;
                        z3 = z;
                    } else if (iApply != iMaybeFilterValue) {
                        range.set(i, i8 - 1, iMaybeFilterValue);
                        return z;
                    }
                    c2 = c;
                    i8 = (i8 + 512) & (-512);
                    i9 = this.dataNullOffset;
                    if (i8 >= this.highStart) {
                        if (maybeFilterValue(this.data.getFromIndex(this.dataLength - 2), this.nullValue, iApply, valueFilter) != iMaybeFilterValue) {
                            i5 = i8 - 1;
                        } else {
                            i5 = 1114111;
                        }
                        range.set(i, i5, iMaybeFilterValue);
                        return z;
                    }
                    z2 = z;
                    i9 = i9;
                } else {
                    i2 = (i8 >> 4) & 31;
                    i3 = 32;
                    i4 = 16;
                    c2 = c;
                }
            }
            while (true) {
                if ((c & 32768) == 0) {
                    i6 = i2;
                    i7 = this.index[c + i6];
                } else {
                    i6 = i2;
                    int i14 = (c & 32767) + (i6 & (-8)) + (i6 >> 3);
                    int i15 = i6 & 7;
                    char[] cArr2 = this.index;
                    i7 = ((cArr2[i14] << ((i15 * 2) + 2)) & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) | cArr2[i14 + 1 + i15];
                }
                if (i7 != i9 || i8 - i < i4) {
                    int i16 = i4 - 1;
                    if (i7 != this.dataNullOffset) {
                        int i17 = (i8 & i16) + i7;
                        int fromIndex2 = this.data.getFromIndex(i17);
                        if (!z3) {
                            iMaybeFilterValue = maybeFilterValue(fromIndex2, this.nullValue, iApply, valueFilter);
                            i10 = fromIndex2;
                            z3 = z;
                        } else if (fromIndex2 != i10) {
                            if (valueFilter == null || maybeFilterValue(fromIndex2, this.nullValue, iApply, valueFilter) != iMaybeFilterValue) {
                                range.set(i, i8 - 1, iMaybeFilterValue);
                                return z;
                            }
                            i10 = fromIndex2;
                        }
                        while (true) {
                            int i18 = i8 + 1;
                            if ((i18 & i16) == 0) {
                                i9 = i7;
                                i8 = i18;
                                break;
                            }
                            i17++;
                            int fromIndex3 = this.data.getFromIndex(i17);
                            if (fromIndex3 != i10) {
                                if (valueFilter == null || maybeFilterValue(fromIndex3, this.nullValue, iApply, valueFilter) != iMaybeFilterValue) {
                                    range.set(i, i8, iMaybeFilterValue);
                                    return z;
                                }
                                i10 = fromIndex3;
                            }
                            i8 = i18;
                        }
                    } else {
                        if (!z3) {
                            i10 = this.nullValue;
                            iMaybeFilterValue = iApply;
                            z3 = z;
                        } else if (iApply != iMaybeFilterValue) {
                            range.set(i, i8 - 1, iMaybeFilterValue);
                            return z;
                        }
                        i8 = (~i16) & (i8 + i4);
                        i9 = i7;
                    }
                } else {
                    i8 += i4;
                    i9 = i9;
                }
                i2 = i6 + 1;
                if (i2 >= i3) {
                    break;
                }
                c = c;
            }
            if (i8 >= this.highStart) {
                if (maybeFilterValue(this.data.getFromIndex(this.dataLength - 2), this.nullValue, iApply, valueFilter) != iMaybeFilterValue) {
                    i5 = i8 - 1;
                } else {
                    i5 = 1114111;
                }
                range.set(i, i5, iMaybeFilterValue);
                return z;
            }
            z2 = z;
            i9 = i9;
        }
    }

    public final int toBinary(OutputStream outputStream) {
        try {
            DataOutputStream dataOutputStream = new DataOutputStream(outputStream);
            dataOutputStream.writeInt(1416784179);
            dataOutputStream.writeChar(((this.dataLength & 983040) >> 4) | ((983040 & this.dataNullOffset) >> 8) | (getType().ordinal() << 6) | getValueWidth().ordinal());
            dataOutputStream.writeChar(this.index.length);
            dataOutputStream.writeChar(this.dataLength);
            dataOutputStream.writeChar(this.index3NullOffset);
            dataOutputStream.writeChar(this.dataNullOffset);
            dataOutputStream.writeChar(this.highStart >> 9);
            for (char c : this.index) {
                dataOutputStream.writeChar(c);
            }
            return 16 + (this.index.length * 2) + this.data.write(dataOutputStream);
        } catch (IOException e) {
            throw new ICUUncheckedIOException(e);
        }
    }

    private static abstract class Data {
        abstract int getDataLength();

        abstract int getFromIndex(int i);

        abstract ValueWidth getValueWidth();

        abstract int write(DataOutputStream dataOutputStream) throws IOException;

        private Data() {
        }

        /* synthetic */ Data(AnonymousClass1 anonymousClass1) {
            this();
        }
    }

    private static final class Data16 extends Data {
        char[] array;

        Data16(char[] cArr) {
            super(null);
            this.array = cArr;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        ValueWidth getValueWidth() {
            return ValueWidth.BITS_16;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int getDataLength() {
            return this.array.length;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int getFromIndex(int i) {
            return this.array[i];
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int write(DataOutputStream dataOutputStream) throws IOException {
            for (char c : this.array) {
                dataOutputStream.writeChar(c);
            }
            return this.array.length * 2;
        }
    }

    private static final class Data32 extends Data {
        int[] array;

        Data32(int[] iArr) {
            super(null);
            this.array = iArr;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        ValueWidth getValueWidth() {
            return ValueWidth.BITS_32;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int getDataLength() {
            return this.array.length;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int getFromIndex(int i) {
            return this.array[i];
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int write(DataOutputStream dataOutputStream) throws IOException {
            for (int i : this.array) {
                dataOutputStream.writeInt(i);
            }
            return this.array.length * 4;
        }
    }

    private static final class Data8 extends Data {
        byte[] array;

        Data8(byte[] bArr) {
            super(null);
            this.array = bArr;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        ValueWidth getValueWidth() {
            return ValueWidth.BITS_8;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int getDataLength() {
            return this.array.length;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int getFromIndex(int i) {
            return this.array[i] & 255;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Data
        int write(DataOutputStream dataOutputStream) throws IOException {
            for (byte b : this.array) {
                dataOutputStream.writeByte(b);
            }
            return this.array.length;
        }
    }

    @Deprecated
    protected final int fastIndex(int i) {
        return this.index[i >> 6] + (i & 63);
    }

    @Deprecated
    protected final int smallIndex(Type type, int i) {
        if (i >= this.highStart) {
            return this.dataLength - 2;
        }
        return internalSmallIndex(type, i);
    }

    private final int internalSmallIndex(Type type, int i) {
        int i2;
        int i3 = i >> 14;
        int i4 = type == Type.FAST ? i3 + PointerIconCompat.TYPE_GRAB : i3 + 64;
        char[] cArr = this.index;
        char c = cArr[cArr[i4] + ((i >> 9) & 31)];
        int i5 = i >> 4;
        int i6 = i5 & 31;
        if ((32768 & c) == 0) {
            i2 = cArr[c + i6];
        } else {
            int i7 = (c & 32767) + (i5 & 24) + (i6 >> 3);
            int i8 = i5 & 7;
            i2 = cArr[i7 + 1 + i8] | ((cArr[i7] << ((i8 * 2) + 2)) & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE);
        }
        return i2 + (i & 15);
    }

    public static abstract class Fast extends CodePointTrie {
        public abstract int bmpGet(int i);

        public abstract int suppGet(int i);

        /* synthetic */ Fast(char[] cArr, Data data, int i, int i2, int i3, AnonymousClass1 anonymousClass1) {
            this(cArr, data, i, i2, i3);
        }

        private Fast(char[] cArr, Data data, int i, int i2, int i3) {
            super(cArr, data, i, i2, i3, null);
        }

        public static Fast fromBinary(ValueWidth valueWidth, ByteBuffer byteBuffer) {
            return (Fast) CodePointTrie.fromBinary(Type.FAST, valueWidth, byteBuffer);
        }

        @Override // com.ibm.icu.util.CodePointTrie
        public final Type getType() {
            return Type.FAST;
        }

        @Override // com.ibm.icu.util.CodePointTrie
        @Deprecated
        protected final int cpIndex(int i) {
            if (i >= 0) {
                if (i <= 65535) {
                    return fastIndex(i);
                }
                if (i <= 1114111) {
                    return smallIndex(Type.FAST, i);
                }
            }
            return this.dataLength - 1;
        }

        @Override // com.ibm.icu.util.CodePointMap
        public final CodePointMap.StringIterator stringIterator(CharSequence charSequence, int i) {
            return new FastStringIterator(this, charSequence, i, null);
        }

        private final class FastStringIterator extends CodePointMap.StringIterator {
            /* synthetic */ FastStringIterator(Fast fast, CharSequence charSequence, int i, AnonymousClass1 anonymousClass1) {
                this(charSequence, i);
            }

            private FastStringIterator(CharSequence charSequence, int i) {
                super(charSequence, i);
            }

            /* JADX WARN: Code duplicated, block: B:16:0x005e  */
            @Override // com.ibm.icu.util.CodePointMap.StringIterator
            public boolean next() {
                int iSmallIndex;
                if (this.sIndex >= this.s.length()) {
                    return false;
                }
                CharSequence charSequence = this.s;
                int i = this.sIndex;
                this.sIndex = i + 1;
                char cCharAt = charSequence.charAt(i);
                this.c = cCharAt;
                if (!Character.isSurrogate(cCharAt)) {
                    iSmallIndex = Fast.this.fastIndex(this.c);
                } else if (Normalizer2Impl.UTF16Plus.isSurrogateLead(cCharAt) && this.sIndex < this.s.length()) {
                    char cCharAt2 = this.s.charAt(this.sIndex);
                    if (Character.isLowSurrogate(cCharAt2)) {
                        this.sIndex++;
                        this.c = Character.toCodePoint(cCharAt, cCharAt2);
                        iSmallIndex = Fast.this.smallIndex(Type.FAST, this.c);
                    } else {
                        iSmallIndex = Fast.this.dataLength - 1;
                    }
                } else {
                    iSmallIndex = Fast.this.dataLength - 1;
                }
                this.value = Fast.this.data.getFromIndex(iSmallIndex);
                return true;
            }

            /* JADX WARN: Code duplicated, block: B:16:0x0052  */
            @Override // com.ibm.icu.util.CodePointMap.StringIterator
            public boolean previous() {
                int iSmallIndex;
                if (this.sIndex <= 0) {
                    return false;
                }
                CharSequence charSequence = this.s;
                int i = this.sIndex - 1;
                this.sIndex = i;
                char cCharAt = charSequence.charAt(i);
                this.c = cCharAt;
                if (!Character.isSurrogate(cCharAt)) {
                    iSmallIndex = Fast.this.fastIndex(this.c);
                } else if (!Normalizer2Impl.UTF16Plus.isSurrogateLead(cCharAt) && this.sIndex > 0) {
                    char cCharAt2 = this.s.charAt(this.sIndex - 1);
                    if (Character.isHighSurrogate(cCharAt2)) {
                        this.sIndex--;
                        this.c = Character.toCodePoint(cCharAt2, cCharAt);
                        iSmallIndex = Fast.this.smallIndex(Type.FAST, this.c);
                    } else {
                        iSmallIndex = Fast.this.dataLength - 1;
                    }
                } else {
                    iSmallIndex = Fast.this.dataLength - 1;
                }
                this.value = Fast.this.data.getFromIndex(iSmallIndex);
                return true;
            }
        }
    }

    public static abstract class Small extends CodePointTrie {
        /* synthetic */ Small(char[] cArr, Data data, int i, int i2, int i3, AnonymousClass1 anonymousClass1) {
            this(cArr, data, i, i2, i3);
        }

        private Small(char[] cArr, Data data, int i, int i2, int i3) {
            super(cArr, data, i, i2, i3, null);
        }

        public static Small fromBinary(ValueWidth valueWidth, ByteBuffer byteBuffer) {
            return (Small) CodePointTrie.fromBinary(Type.SMALL, valueWidth, byteBuffer);
        }

        @Override // com.ibm.icu.util.CodePointTrie
        public final Type getType() {
            return Type.SMALL;
        }

        @Override // com.ibm.icu.util.CodePointTrie
        @Deprecated
        protected final int cpIndex(int i) {
            if (i >= 0) {
                if (i <= 4095) {
                    return fastIndex(i);
                }
                if (i <= 1114111) {
                    return smallIndex(Type.SMALL, i);
                }
            }
            return this.dataLength - 1;
        }

        @Override // com.ibm.icu.util.CodePointMap
        public final CodePointMap.StringIterator stringIterator(CharSequence charSequence, int i) {
            return new SmallStringIterator(this, charSequence, i, null);
        }

        private final class SmallStringIterator extends CodePointMap.StringIterator {
            /* synthetic */ SmallStringIterator(Small small, CharSequence charSequence, int i, AnonymousClass1 anonymousClass1) {
                this(charSequence, i);
            }

            private SmallStringIterator(CharSequence charSequence, int i) {
                super(charSequence, i);
            }

            /* JADX WARN: Code duplicated, block: B:16:0x005e  */
            @Override // com.ibm.icu.util.CodePointMap.StringIterator
            public boolean next() {
                int iSmallIndex;
                if (this.sIndex >= this.s.length()) {
                    return false;
                }
                CharSequence charSequence = this.s;
                int i = this.sIndex;
                this.sIndex = i + 1;
                char cCharAt = charSequence.charAt(i);
                this.c = cCharAt;
                if (!Character.isSurrogate(cCharAt)) {
                    iSmallIndex = Small.this.cpIndex(this.c);
                } else if (Normalizer2Impl.UTF16Plus.isSurrogateLead(cCharAt) && this.sIndex < this.s.length()) {
                    char cCharAt2 = this.s.charAt(this.sIndex);
                    if (Character.isLowSurrogate(cCharAt2)) {
                        this.sIndex++;
                        this.c = Character.toCodePoint(cCharAt, cCharAt2);
                        iSmallIndex = Small.this.smallIndex(Type.SMALL, this.c);
                    } else {
                        iSmallIndex = Small.this.dataLength - 1;
                    }
                } else {
                    iSmallIndex = Small.this.dataLength - 1;
                }
                this.value = Small.this.data.getFromIndex(iSmallIndex);
                return true;
            }

            /* JADX WARN: Code duplicated, block: B:16:0x0052  */
            @Override // com.ibm.icu.util.CodePointMap.StringIterator
            public boolean previous() {
                int iSmallIndex;
                if (this.sIndex <= 0) {
                    return false;
                }
                CharSequence charSequence = this.s;
                int i = this.sIndex - 1;
                this.sIndex = i;
                char cCharAt = charSequence.charAt(i);
                this.c = cCharAt;
                if (!Character.isSurrogate(cCharAt)) {
                    iSmallIndex = Small.this.cpIndex(this.c);
                } else if (!Normalizer2Impl.UTF16Plus.isSurrogateLead(cCharAt) && this.sIndex > 0) {
                    char cCharAt2 = this.s.charAt(this.sIndex - 1);
                    if (Character.isHighSurrogate(cCharAt2)) {
                        this.sIndex--;
                        this.c = Character.toCodePoint(cCharAt2, cCharAt);
                        iSmallIndex = Small.this.smallIndex(Type.SMALL, this.c);
                    } else {
                        iSmallIndex = Small.this.dataLength - 1;
                    }
                } else {
                    iSmallIndex = Small.this.dataLength - 1;
                }
                this.value = Small.this.data.getFromIndex(iSmallIndex);
                return true;
            }
        }
    }

    public static final class Fast16 extends Fast {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final char[] dataArray;

        Fast16(char[] cArr, char[] cArr2, int i, int i2, int i3) {
            super(cArr, new Data16(cArr2), i, i2, i3, null);
            this.dataArray = cArr2;
        }

        public static Fast16 fromBinary(ByteBuffer byteBuffer) {
            return (Fast16) CodePointTrie.fromBinary(Type.FAST, ValueWidth.BITS_16, byteBuffer);
        }

        @Override // com.ibm.icu.util.CodePointTrie, com.ibm.icu.util.CodePointMap
        public final int get(int i) {
            return this.dataArray[cpIndex(i)];
        }

        @Override // com.ibm.icu.util.CodePointTrie.Fast
        public final int bmpGet(int i) {
            return this.dataArray[fastIndex(i)];
        }

        @Override // com.ibm.icu.util.CodePointTrie.Fast
        public final int suppGet(int i) {
            return this.dataArray[smallIndex(Type.FAST, i)];
        }
    }

    public static final class Fast32 extends Fast {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final int[] dataArray;

        Fast32(char[] cArr, int[] iArr, int i, int i2, int i3) {
            super(cArr, new Data32(iArr), i, i2, i3, null);
            this.dataArray = iArr;
        }

        public static Fast32 fromBinary(ByteBuffer byteBuffer) {
            return (Fast32) CodePointTrie.fromBinary(Type.FAST, ValueWidth.BITS_32, byteBuffer);
        }

        @Override // com.ibm.icu.util.CodePointTrie, com.ibm.icu.util.CodePointMap
        public final int get(int i) {
            return this.dataArray[cpIndex(i)];
        }

        @Override // com.ibm.icu.util.CodePointTrie.Fast
        public final int bmpGet(int i) {
            return this.dataArray[fastIndex(i)];
        }

        @Override // com.ibm.icu.util.CodePointTrie.Fast
        public final int suppGet(int i) {
            return this.dataArray[smallIndex(Type.FAST, i)];
        }
    }

    public static final class Fast8 extends Fast {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final byte[] dataArray;

        Fast8(char[] cArr, byte[] bArr, int i, int i2, int i3) {
            super(cArr, new Data8(bArr), i, i2, i3, null);
            this.dataArray = bArr;
        }

        public static Fast8 fromBinary(ByteBuffer byteBuffer) {
            return (Fast8) CodePointTrie.fromBinary(Type.FAST, ValueWidth.BITS_8, byteBuffer);
        }

        @Override // com.ibm.icu.util.CodePointTrie, com.ibm.icu.util.CodePointMap
        public final int get(int i) {
            return this.dataArray[cpIndex(i)] & 255;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Fast
        public final int bmpGet(int i) {
            return this.dataArray[fastIndex(i)] & 255;
        }

        @Override // com.ibm.icu.util.CodePointTrie.Fast
        public final int suppGet(int i) {
            return this.dataArray[smallIndex(Type.FAST, i)] & 255;
        }
    }

    public static final class Small16 extends Small {
        Small16(char[] cArr, char[] cArr2, int i, int i2, int i3) {
            super(cArr, new Data16(cArr2), i, i2, i3, null);
        }

        public static Small16 fromBinary(ByteBuffer byteBuffer) {
            return (Small16) CodePointTrie.fromBinary(Type.SMALL, ValueWidth.BITS_16, byteBuffer);
        }
    }

    public static final class Small32 extends Small {
        Small32(char[] cArr, int[] iArr, int i, int i2, int i3) {
            super(cArr, new Data32(iArr), i, i2, i3, null);
        }

        public static Small32 fromBinary(ByteBuffer byteBuffer) {
            return (Small32) CodePointTrie.fromBinary(Type.SMALL, ValueWidth.BITS_32, byteBuffer);
        }
    }

    public static final class Small8 extends Small {
        Small8(char[] cArr, byte[] bArr, int i, int i2, int i3) {
            super(cArr, new Data8(bArr), i, i2, i3, null);
        }

        public static Small8 fromBinary(ByteBuffer byteBuffer) {
            return (Small8) CodePointTrie.fromBinary(Type.SMALL, ValueWidth.BITS_8, byteBuffer);
        }
    }
}
