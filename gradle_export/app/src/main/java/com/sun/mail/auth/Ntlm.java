package com.sun.mail.auth;

import com.ibm.icu.lang.UCharacterEnums;
import com.sun.mail.util.BASE64DecoderStream;
import com.sun.mail.util.BASE64EncoderStream;
import com.sun.mail.util.MailLogger;
import java.io.UnsupportedEncodingException;
import java.security.GeneralSecurityException;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import java.util.logging.Level;
import javax.crypto.Cipher;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.DESKeySpec;
import org.apache.http.message.TokenParser;
import org.apache.poi.hssf.record.formula.Ptg;
import org.apache.poi.hssf.record.formula.RefPtg;

/* JADX INFO: loaded from: classes5.dex */
public class Ntlm {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static char[] hex = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};
    private Cipher cipher;
    private SecretKeyFactory fac;
    private String hostname;
    private MailLogger logger;
    private MD4 md4;
    private String ntdomain;
    private String password;
    private byte[] type1;
    private byte[] type3;
    private String username;

    private void init0() {
        byte[] bArr = new byte[256];
        this.type1 = bArr;
        this.type3 = new byte[256];
        System.arraycopy(new byte[]{78, 84, 76, 77, 83, 83, 80, 0, 1}, 0, bArr, 0, 9);
        byte[] bArr2 = this.type1;
        bArr2[12] = 3;
        bArr2[13] = -78;
        bArr2[28] = 32;
        System.arraycopy(new byte[]{78, 84, 76, 77, 83, 83, 80, 0, 3}, 0, this.type3, 0, 9);
        byte[] bArr3 = this.type3;
        bArr3[12] = UCharacterEnums.ECharacterCategory.MATH_SYMBOL;
        bArr3[14] = UCharacterEnums.ECharacterCategory.MATH_SYMBOL;
        bArr3[20] = UCharacterEnums.ECharacterCategory.MATH_SYMBOL;
        bArr3[22] = UCharacterEnums.ECharacterCategory.MATH_SYMBOL;
        bArr3[32] = Ptg.CLASS_ARRAY;
        bArr3[60] = 1;
        bArr3[61] = -126;
        try {
            this.fac = SecretKeyFactory.getInstance("DES");
            this.cipher = Cipher.getInstance("DES/ECB/NoPadding");
            this.md4 = new MD4();
        } catch (NoSuchAlgorithmException | NoSuchPaddingException unused) {
        }
    }

    public Ntlm(String str, String str2, String str3, String str4, MailLogger mailLogger) {
        int iIndexOf = str2.indexOf(46);
        str2 = iIndexOf != -1 ? str2.substring(0, iIndexOf) : str2;
        int iIndexOf2 = str3.indexOf(92);
        if (iIndexOf2 != -1) {
            str = str3.substring(0, iIndexOf2).toUpperCase(Locale.ENGLISH);
            str3 = str3.substring(iIndexOf2 + 1);
        } else if (str == null) {
            str = "";
        }
        this.ntdomain = str;
        this.hostname = str2;
        this.username = str3;
        this.password = str4;
        this.logger = mailLogger.getLogger(getClass(), "DEBUG NTLM");
        init0();
    }

    private void copybytes(byte[] bArr, int i, String str, String str2) {
        try {
            byte[] bytes = str.getBytes(str2);
            System.arraycopy(bytes, 0, bArr, i, bytes.length);
        } catch (UnsupportedEncodingException unused) {
        }
    }

    public String generateType1Msg(int i) {
        int length = this.ntdomain.length();
        byte[] bArr = this.type1;
        byte b = (byte) (length % 256);
        bArr[16] = b;
        byte b2 = (byte) (length / 256);
        bArr[17] = b2;
        bArr[18] = b;
        bArr[19] = b2;
        if (length == 0) {
            bArr[13] = (byte) (bArr[13] & (-17));
        }
        int length2 = this.hostname.length();
        byte[] bArr2 = this.type1;
        byte b3 = (byte) (length2 % 256);
        bArr2[24] = b3;
        byte b4 = (byte) (length2 / 256);
        bArr2[25] = b4;
        bArr2[26] = b3;
        bArr2[27] = b4;
        copybytes(bArr2, 32, this.hostname, "iso-8859-1");
        int i2 = length2 + 32;
        copybytes(this.type1, i2, this.ntdomain, "iso-8859-1");
        byte[] bArr3 = this.type1;
        bArr3[20] = (byte) (i2 % 256);
        bArr3[21] = (byte) (i2 / 256);
        int i3 = i2 + length;
        byte[] bArr4 = new byte[i3];
        System.arraycopy(bArr3, 0, bArr4, 0, i3);
        if (this.logger.isLoggable(Level.FINE)) {
            this.logger.fine("type 1 message: " + toHex(bArr4));
        }
        try {
            return new String(BASE64EncoderStream.encode(bArr4), "iso-8859-1");
        } catch (UnsupportedEncodingException unused) {
            return null;
        }
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 1221. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    private byte[] makeDesKey(byte[] r18, int r19) {
        /*
            r17 = this;
            r0 = r18
            int r1 = r0.length
            int[] r2 = new int[r1]
            r4 = 0
        L6:
            if (r4 >= r1) goto L13
            r5 = r0[r4]
            if (r5 >= 0) goto Le
            int r5 = r5 + 256
        Le:
            r2[r4] = r5
            int r4 = r4 + 1
            goto L6
        L13:
            r0 = r2[r19]
            byte r1 = (byte) r0
            r4 = 7
            int r0 = r0 << r4
            r0 = r0 & 255(0xff, float:3.57E-43)
            int r5 = r19 + 1
            r5 = r2[r5]
            int r6 = r5 >> 1
            r0 = r0 | r6
            byte r0 = (byte) r0
            r6 = 6
            int r5 = r5 << r6
            r5 = r5 & 255(0xff, float:3.57E-43)
            int r7 = r19 + 2
            r7 = r2[r7]
            int r8 = r7 >> 2
            r5 = r5 | r8
            byte r5 = (byte) r5
            r8 = 5
            int r7 = r7 << r8
            r7 = r7 & 255(0xff, float:3.57E-43)
            int r9 = r19 + 3
            r9 = r2[r9]
            int r10 = r9 >> 3
            r7 = r7 | r10
            byte r7 = (byte) r7
            r10 = 4
            int r9 = r9 << r10
            r9 = r9 & 255(0xff, float:3.57E-43)
            int r11 = r19 + 4
            r11 = r2[r11]
            int r12 = r11 >> 4
            r9 = r9 | r12
            byte r9 = (byte) r9
            r12 = 3
            int r11 = r11 << r12
            r11 = r11 & 255(0xff, float:3.57E-43)
            int r13 = r19 + 5
            r13 = r2[r13]
            int r14 = r13 >> 5
            r11 = r11 | r14
            byte r11 = (byte) r11
            r14 = 2
            int r13 = r13 << r14
            r13 = r13 & 255(0xff, float:3.57E-43)
            int r15 = r19 + 6
            r2 = r2[r15]
            int r15 = r2 >> 6
            r13 = r13 | r15
            byte r13 = (byte) r13
            r15 = 1
            int r2 = r2 << r15
            r2 = r2 & 255(0xff, float:3.57E-43)
            byte r2 = (byte) r2
            r16 = 0
            r3 = 8
            byte[] r3 = new byte[r3]
            r3[r16] = r1
            r3[r15] = r0
            r3[r14] = r5
            r3[r12] = r7
            r3[r10] = r9
            r3[r8] = r11
            r3[r6] = r13
            r3[r4] = r2
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.sun.mail.auth.Ntlm.makeDesKey(byte[], int):byte[]");
    }

    private byte[] calcLMHash() throws GeneralSecurityException {
        byte[] bytes;
        byte[] bArr = {75, 71, 83, 33, Ptg.CLASS_ARRAY, 35, RefPtg.sid, 37};
        try {
            bytes = this.password.toUpperCase(Locale.ENGLISH).getBytes("iso-8859-1");
        } catch (UnsupportedEncodingException unused) {
            bytes = null;
        }
        byte[] bArr2 = new byte[14];
        int length = this.password.length();
        System.arraycopy(bytes, 0, bArr2, 0, length <= 14 ? length : 14);
        DESKeySpec dESKeySpec = new DESKeySpec(makeDesKey(bArr2, 0));
        DESKeySpec dESKeySpec2 = new DESKeySpec(makeDesKey(bArr2, 7));
        SecretKey secretKeyGenerateSecret = this.fac.generateSecret(dESKeySpec);
        SecretKey secretKeyGenerateSecret2 = this.fac.generateSecret(dESKeySpec2);
        this.cipher.init(1, secretKeyGenerateSecret);
        byte[] bArrDoFinal = this.cipher.doFinal(bArr, 0, 8);
        this.cipher.init(1, secretKeyGenerateSecret2);
        byte[] bArrDoFinal2 = this.cipher.doFinal(bArr, 0, 8);
        byte[] bArr3 = new byte[21];
        System.arraycopy(bArrDoFinal, 0, bArr3, 0, 8);
        System.arraycopy(bArrDoFinal2, 0, bArr3, 8, 8);
        return bArr3;
    }

    private byte[] calcNTHash() throws GeneralSecurityException {
        byte[] bytes;
        try {
            bytes = this.password.getBytes("UnicodeLittleUnmarked");
        } catch (UnsupportedEncodingException unused) {
            bytes = null;
        }
        byte[] bArr = new byte[21];
        System.arraycopy(this.md4.digest(bytes), 0, bArr, 0, 16);
        return bArr;
    }

    private byte[] calcResponse(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        DESKeySpec dESKeySpec = new DESKeySpec(makeDesKey(bArr, 0));
        DESKeySpec dESKeySpec2 = new DESKeySpec(makeDesKey(bArr, 7));
        DESKeySpec dESKeySpec3 = new DESKeySpec(makeDesKey(bArr, 14));
        SecretKey secretKeyGenerateSecret = this.fac.generateSecret(dESKeySpec);
        SecretKey secretKeyGenerateSecret2 = this.fac.generateSecret(dESKeySpec2);
        SecretKey secretKeyGenerateSecret3 = this.fac.generateSecret(dESKeySpec3);
        this.cipher.init(1, secretKeyGenerateSecret);
        byte[] bArrDoFinal = this.cipher.doFinal(bArr2, 0, 8);
        this.cipher.init(1, secretKeyGenerateSecret2);
        byte[] bArrDoFinal2 = this.cipher.doFinal(bArr2, 0, 8);
        this.cipher.init(1, secretKeyGenerateSecret3);
        byte[] bArrDoFinal3 = this.cipher.doFinal(bArr2, 0, 8);
        byte[] bArr3 = new byte[24];
        System.arraycopy(bArrDoFinal, 0, bArr3, 0, 8);
        System.arraycopy(bArrDoFinal2, 0, bArr3, 8, 8);
        System.arraycopy(bArrDoFinal3, 0, bArr3, 16, 8);
        return bArr3;
    }

    public String generateType3Msg(String str) {
        byte[] bArrDecode;
        try {
            try {
                bArrDecode = BASE64DecoderStream.decode(str.getBytes("us-ascii"));
            } catch (UnsupportedEncodingException unused) {
                bArrDecode = null;
            }
            byte[] bArr = new byte[8];
            System.arraycopy(bArrDecode, 24, bArr, 0, 8);
            int length = this.username.length() * 2;
            byte[] bArr2 = this.type3;
            byte b = (byte) (length % 256);
            bArr2[38] = b;
            bArr2[36] = b;
            byte b2 = (byte) (length / 256);
            bArr2[39] = b2;
            bArr2[37] = b2;
            int length2 = this.ntdomain.length() * 2;
            byte[] bArr3 = this.type3;
            byte b3 = (byte) (length2 % 256);
            bArr3[30] = b3;
            bArr3[28] = b3;
            byte b4 = (byte) (length2 / 256);
            bArr3[31] = b4;
            bArr3[29] = b4;
            int length3 = this.hostname.length() * 2;
            byte[] bArr4 = this.type3;
            byte b5 = (byte) (length3 % 256);
            bArr4[46] = b5;
            bArr4[44] = b5;
            byte b6 = (byte) (length3 / 256);
            bArr4[47] = b6;
            bArr4[45] = b6;
            copybytes(bArr4, 64, this.ntdomain, "UnicodeLittleUnmarked");
            byte[] bArr5 = this.type3;
            bArr5[32] = (byte) 64;
            bArr5[33] = (byte) 0;
            int i = length2 + 64;
            copybytes(bArr5, i, this.username, "UnicodeLittleUnmarked");
            byte[] bArr6 = this.type3;
            bArr6[40] = (byte) (i % 256);
            bArr6[41] = (byte) (i / 256);
            int i2 = i + length;
            copybytes(bArr6, i2, this.hostname, "UnicodeLittleUnmarked");
            byte[] bArr7 = this.type3;
            bArr7[48] = (byte) (i2 % 256);
            bArr7[49] = (byte) (i2 / 256);
            int i3 = i2 + length3;
            byte[] bArrCalcResponse = calcResponse(calcLMHash(), bArr);
            byte[] bArrCalcResponse2 = calcResponse(calcNTHash(), bArr);
            System.arraycopy(bArrCalcResponse, 0, this.type3, i3, 24);
            byte[] bArr8 = this.type3;
            bArr8[16] = (byte) (i3 % 256);
            bArr8[17] = (byte) (i3 / 256);
            int i4 = i3 + 24;
            System.arraycopy(bArrCalcResponse2, 0, bArr8, i4, 24);
            byte[] bArr9 = this.type3;
            bArr9[24] = (byte) (i4 % 256);
            bArr9[25] = (byte) (i4 / 256);
            int i5 = i3 + 48;
            bArr9[56] = (byte) (i5 % 256);
            bArr9[57] = (byte) (i5 / 256);
            byte[] bArr10 = new byte[i5];
            System.arraycopy(bArr9, 0, bArr10, 0, i5);
            if (this.logger.isLoggable(Level.FINE)) {
                this.logger.fine("type 3 message: " + toHex(bArr10));
            }
            try {
                return new String(BASE64EncoderStream.encode(bArr10), "iso-8859-1");
            } catch (UnsupportedEncodingException unused2) {
                return null;
            }
        } catch (GeneralSecurityException e) {
            this.logger.log(Level.FINE, "GeneralSecurityException", (Throwable) e);
            return "";
        }
    }

    private static String toHex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 3);
        for (int i = 0; i < bArr.length; i++) {
            sb.append(hex[(bArr[i] >> 4) & 15]);
            sb.append(hex[bArr[i] & 15]);
            sb.append(TokenParser.SP);
        }
        return sb.toString();
    }
}
