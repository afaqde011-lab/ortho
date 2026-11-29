package com.ibm.icu.util;

import com.ibm.icu.impl.Utility;
import java.nio.ByteBuffer;
import kotlin.UByte;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class ByteArrayWrapper implements Comparable<ByteArrayWrapper> {
    public byte[] bytes;
    public int size;

    public ByteArrayWrapper() {
    }

    public ByteArrayWrapper(ByteBuffer byteBuffer) {
        int iLimit = byteBuffer.limit();
        this.size = iLimit;
        byte[] bArr = new byte[iLimit];
        this.bytes = bArr;
        byteBuffer.get(bArr, 0, iLimit);
    }

    public ByteArrayWrapper(byte[] bArr, int i) {
        if ((bArr != null || i == 0) && i >= 0 && (bArr == null || i <= bArr.length)) {
            this.bytes = bArr;
            this.size = i;
        } else {
            throw new IndexOutOfBoundsException("illegal size: " + i);
        }
    }

    private static final void copyBytes(byte[] bArr, int i, byte[] bArr2, int i2, int i3) {
        if (i3 >= 64) {
            System.arraycopy(bArr, i, bArr2, i2, i3);
            return;
        }
        while (true) {
            i3--;
            if (i3 < 0) {
                return;
            }
            bArr2[i2] = bArr[i];
            i++;
            i2++;
        }
    }

    public final ByteArrayWrapper append(byte[] bArr, int i, int i2) {
        int i3 = i2 - i;
        ensureCapacity(this.size + i3);
        copyBytes(bArr, i, this.bytes, this.size, i3);
        this.size += i3;
        return this;
    }

    @Override // java.lang.Comparable
    public int compareTo(ByteArrayWrapper byteArrayWrapper) {
        if (this == byteArrayWrapper) {
            return 0;
        }
        int i = this.size;
        int i2 = byteArrayWrapper.size;
        if (i >= i2) {
            i = i2;
        }
        for (int i3 = 0; i3 < i; i3++) {
            byte b = this.bytes[i3];
            byte b2 = byteArrayWrapper.bytes[i3];
            if (b != b2) {
                return (b & UByte.MAX_VALUE) - (b2 & UByte.MAX_VALUE);
            }
        }
        return this.size - byteArrayWrapper.size;
    }

    public ByteArrayWrapper ensureCapacity(int i) {
        byte[] bArr = this.bytes;
        if (bArr != null && bArr.length >= i) {
            return this;
        }
        byte[] bArr2 = new byte[i];
        if (bArr != null) {
            copyBytes(bArr, 0, bArr2, 0, this.size);
        }
        this.bytes = bArr2;
        return this;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null) {
            return false;
        }
        try {
            ByteArrayWrapper byteArrayWrapper = (ByteArrayWrapper) obj;
            if (this.size != byteArrayWrapper.size) {
                return false;
            }
            for (int i = 0; i < this.size; i++) {
                if (this.bytes[i] != byteArrayWrapper.bytes[i]) {
                    return false;
                }
            }
            return true;
        } catch (ClassCastException unused) {
            return false;
        }
    }

    public int hashCode() {
        int i = this.size;
        for (int i2 = 0; i2 < this.size; i2++) {
            i = (i * 37) + this.bytes[i2];
        }
        return i;
    }

    public final byte[] releaseBytes() {
        byte[] bArr = this.bytes;
        this.bytes = null;
        this.size = 0;
        return bArr;
    }

    public final ByteArrayWrapper set(byte[] bArr, int i, int i2) {
        this.size = 0;
        append(bArr, i, i2);
        return this;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < this.size; i++) {
            if (i != 0) {
                sb.append(" ");
            }
            sb.append(Utility.hex(this.bytes[i] & UByte.MAX_VALUE, 2));
        }
        return sb.toString();
    }
}
