package net.lingala.zip4j.crypto;

import net.lingala.zip4j.exception.ZipException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface IDecrypter {
    int decryptData(byte[] bArr) throws ZipException;

    int decryptData(byte[] bArr, int i, int i2) throws ZipException;
}
