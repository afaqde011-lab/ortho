package net.lingala.zip4j.model;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ExtraDataRecord {
    private byte[] data;
    private long header;
    private int sizeOfData;

    public byte[] getData() {
        return this.data;
    }

    public long getHeader() {
        return this.header;
    }

    public int getSizeOfData() {
        return this.sizeOfData;
    }

    public void setData(byte[] bArr) {
        this.data = bArr;
    }

    public void setHeader(long j) {
        this.header = j;
    }

    public void setSizeOfData(int i) {
        this.sizeOfData = i;
    }
}
