package com.sun.mail.util;

import com.ibm.icu.impl.UCharacterProperty;
import com.ibm.icu.util.ULocale;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import org.apache.commons.io.IOUtils;

/* JADX INFO: loaded from: classes5.dex */
public class BASE64EncoderStream extends FilterOutputStream {
    private static byte[] newline = {13, 10};
    private static final char[] pem_array = {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', UCharacterProperty.LATIN_SMALL_LETTER_I_, 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', ULocale.PRIVATE_USE_EXTENSION, 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', IOUtils.DIR_SEPARATOR_UNIX};
    private byte[] buffer;
    private int bufsize;
    private int bytesPerLine;
    private int count;
    private int lineLimit;
    private boolean noCRLF;
    private byte[] outbuf;

    public BASE64EncoderStream(OutputStream outputStream, int i) {
        super(outputStream);
        this.bufsize = 0;
        this.count = 0;
        this.noCRLF = false;
        this.buffer = new byte[3];
        if (i == Integer.MAX_VALUE || i < 4) {
            this.noCRLF = true;
            i = 76;
        }
        int i2 = (i / 4) * 4;
        this.bytesPerLine = i2;
        this.lineLimit = (i2 / 4) * 3;
        if (this.noCRLF) {
            this.outbuf = new byte[i2];
            return;
        }
        byte[] bArr = new byte[i2 + 2];
        this.outbuf = bArr;
        bArr[i2] = 13;
        bArr[i2 + 1] = 10;
    }

    public BASE64EncoderStream(OutputStream outputStream) {
        this(outputStream, 76);
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream
    public synchronized void write(byte[] bArr, int i, int i2) throws IOException {
        int i3 = i2 + i;
        while (this.bufsize != 0 && i < i3) {
            write(bArr[i]);
            i++;
        }
        int i4 = ((this.bytesPerLine - this.count) / 4) * 3;
        int i5 = i + i4;
        if (i5 <= i3) {
            int iEncodedSize = encodedSize(i4);
            if (!this.noCRLF) {
                byte[] bArr2 = this.outbuf;
                int i6 = iEncodedSize + 1;
                bArr2[iEncodedSize] = 13;
                iEncodedSize += 2;
                bArr2[i6] = 10;
            }
            this.out.write(encode(bArr, i, i4, this.outbuf), 0, iEncodedSize);
            this.count = 0;
            i = i5;
        }
        while (this.lineLimit + i <= i3) {
            this.out.write(encode(bArr, i, this.lineLimit, this.outbuf));
            i += this.lineLimit;
        }
        if (i + 3 <= i3) {
            int i7 = ((i3 - i) / 3) * 3;
            int iEncodedSize2 = encodedSize(i7);
            this.out.write(encode(bArr, i, i7, this.outbuf), 0, iEncodedSize2);
            i += i7;
            this.count += iEncodedSize2;
        }
        while (i < i3) {
            write(bArr[i]);
            i++;
        }
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream
    public void write(byte[] bArr) throws IOException {
        write(bArr, 0, bArr.length);
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream
    public synchronized void write(int i) throws IOException {
        byte[] bArr = this.buffer;
        int i2 = this.bufsize;
        int i3 = i2 + 1;
        this.bufsize = i3;
        bArr[i2] = (byte) i;
        if (i3 == 3) {
            encode();
            this.bufsize = 0;
        }
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Flushable
    public synchronized void flush() throws IOException {
        if (this.bufsize > 0) {
            encode();
            this.bufsize = 0;
        }
        this.out.flush();
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws IOException {
        flush();
        if (this.count > 0 && !this.noCRLF) {
            this.out.write(newline);
            this.out.flush();
        }
        this.out.close();
    }

    private void encode() throws IOException {
        int iEncodedSize = encodedSize(this.bufsize);
        this.out.write(encode(this.buffer, 0, this.bufsize, this.outbuf), 0, iEncodedSize);
        int i = this.count + iEncodedSize;
        this.count = i;
        if (i >= this.bytesPerLine) {
            if (!this.noCRLF) {
                this.out.write(newline);
            }
            this.count = 0;
        }
    }

    public static byte[] encode(byte[] bArr) {
        return bArr.length == 0 ? bArr : encode(bArr, 0, bArr.length, null);
    }

    private static byte[] encode(byte[] bArr, int i, int i2, byte[] bArr2) {
        if (bArr2 == null) {
            bArr2 = new byte[encodedSize(i2)];
        }
        int i3 = 0;
        while (i2 >= 3) {
            int i4 = i + 2;
            int i5 = ((bArr[i + 1] & 255) | ((bArr[i] & 255) << 8)) << 8;
            i += 3;
            int i6 = i5 | (bArr[i4] & 255);
            char[] cArr = pem_array;
            bArr2[i3 + 3] = (byte) cArr[i6 & 63];
            bArr2[i3 + 2] = (byte) cArr[(i6 >> 6) & 63];
            bArr2[i3 + 1] = (byte) cArr[(i6 >> 12) & 63];
            bArr2[i3] = (byte) cArr[(i6 >> 18) & 63];
            i2 -= 3;
            i3 += 4;
        }
        if (i2 == 1) {
            int i7 = (bArr[i] & 255) << 4;
            bArr2[i3 + 3] = 61;
            bArr2[i3 + 2] = 61;
            char[] cArr2 = pem_array;
            bArr2[i3 + 1] = (byte) cArr2[i7 & 63];
            bArr2[i3] = (byte) cArr2[(i7 >> 6) & 63];
            return bArr2;
        }
        if (i2 == 2) {
            int i8 = ((bArr[i + 1] & 255) | ((bArr[i] & 255) << 8)) << 2;
            bArr2[i3 + 3] = 61;
            char[] cArr3 = pem_array;
            bArr2[i3 + 2] = (byte) cArr3[i8 & 63];
            bArr2[i3 + 1] = (byte) cArr3[(i8 >> 6) & 63];
            bArr2[i3] = (byte) cArr3[(i8 >> 12) & 63];
        }
        return bArr2;
    }

    private static int encodedSize(int i) {
        return ((i + 2) / 3) * 4;
    }
}
