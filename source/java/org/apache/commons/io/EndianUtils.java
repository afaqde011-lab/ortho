package org.apache.commons.io;

import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import net.lingala.zip4j.util.InternalZipConstants;
import org.apache.poi.hssf.record.formula.eval.FunctionEval;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class EndianUtils {
    private static int read(InputStream inputStream) throws IOException {
        int i = inputStream.read();
        if (-1 != i) {
            return i;
        }
        throw new EOFException("Unexpected EOF reached");
    }

    public static double readSwappedDouble(InputStream inputStream) throws IOException {
        return Double.longBitsToDouble(readSwappedLong(inputStream));
    }

    public static double readSwappedDouble(byte[] bArr, int i) {
        return Double.longBitsToDouble(readSwappedLong(bArr, i));
    }

    public static float readSwappedFloat(InputStream inputStream) throws IOException {
        return Float.intBitsToFloat(readSwappedInteger(inputStream));
    }

    public static float readSwappedFloat(byte[] bArr, int i) {
        return Float.intBitsToFloat(readSwappedInteger(bArr, i));
    }

    public static int readSwappedInteger(InputStream inputStream) throws IOException {
        return (read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) + ((read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 8) + ((read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 16) + ((read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 24);
    }

    public static int readSwappedInteger(byte[] bArr, int i) {
        return (bArr[i] & 255) + ((bArr[i + 1] & 255) << 8) + ((bArr[i + 2] & 255) << 16) + ((bArr[i + 3] & 255) << 24);
    }

    public static long readSwappedLong(InputStream inputStream) throws IOException {
        byte[] bArr = new byte[8];
        for (int i = 0; i < 8; i++) {
            bArr[i] = (byte) read(inputStream);
        }
        return readSwappedLong(bArr, 0);
    }

    public static long readSwappedLong(byte[] bArr, int i) {
        return (((long) ((((bArr[i + 4] & 255) + ((bArr[i + 5] & 255) << 8)) + ((bArr[i + 6] & 255) << 16)) + ((bArr[i + 7] & 255) << 24))) << 32) + (((long) ((bArr[i] & 255) + ((bArr[i + 1] & 255) << 8) + ((bArr[i + 2] & 255) << 16) + ((bArr[i + 3] & 255) << 24))) & InternalZipConstants.ZIP_64_LIMIT);
    }

    public static short readSwappedShort(InputStream inputStream) throws IOException {
        return (short) ((read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) + ((read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 8));
    }

    public static short readSwappedShort(byte[] bArr, int i) {
        return (short) ((bArr[i] & 255) + ((bArr[i + 1] & 255) << 8));
    }

    public static long readSwappedUnsignedInteger(InputStream inputStream) throws IOException {
        int i = read(inputStream);
        int i2 = read(inputStream);
        int i3 = read(inputStream);
        return (((long) (read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC)) << 24) + (((long) ((i & FunctionEval.FunctionID.EXTERNAL_FUNC) + ((i2 & FunctionEval.FunctionID.EXTERNAL_FUNC) << 8) + ((i3 & FunctionEval.FunctionID.EXTERNAL_FUNC) << 16))) & InternalZipConstants.ZIP_64_LIMIT);
    }

    public static long readSwappedUnsignedInteger(byte[] bArr, int i) {
        return (((long) (bArr[i + 3] & 255)) << 24) + (((long) ((bArr[i] & 255) + ((bArr[i + 1] & 255) << 8) + ((bArr[i + 2] & 255) << 16))) & InternalZipConstants.ZIP_64_LIMIT);
    }

    public static int readSwappedUnsignedShort(InputStream inputStream) throws IOException {
        return (read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) + ((read(inputStream) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 8);
    }

    public static int readSwappedUnsignedShort(byte[] bArr, int i) {
        return (bArr[i] & 255) + ((bArr[i + 1] & 255) << 8);
    }

    public static double swapDouble(double d) {
        return Double.longBitsToDouble(swapLong(Double.doubleToLongBits(d)));
    }

    public static float swapFloat(float f) {
        return Float.intBitsToFloat(swapInteger(Float.floatToIntBits(f)));
    }

    public static int swapInteger(int i) {
        return ((i & FunctionEval.FunctionID.EXTERNAL_FUNC) << 24) + (((i >> 8) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 16) + (((i >> 16) & FunctionEval.FunctionID.EXTERNAL_FUNC) << 8) + ((i >> 24) & FunctionEval.FunctionID.EXTERNAL_FUNC);
    }

    public static long swapLong(long j) {
        return ((j & 255) << 56) + (((j >> 8) & 255) << 48) + (((j >> 16) & 255) << 40) + (((j >> 24) & 255) << 32) + (((j >> 32) & 255) << 24) + (((j >> 40) & 255) << 16) + (((j >> 48) & 255) << 8) + ((j >> 56) & 255);
    }

    public static short swapShort(short s) {
        return (short) (((s & 255) << 8) + ((s >> 8) & FunctionEval.FunctionID.EXTERNAL_FUNC));
    }

    public static void writeSwappedDouble(OutputStream outputStream, double d) throws IOException {
        writeSwappedLong(outputStream, Double.doubleToLongBits(d));
    }

    public static void writeSwappedDouble(byte[] bArr, int i, double d) {
        writeSwappedLong(bArr, i, Double.doubleToLongBits(d));
    }

    public static void writeSwappedFloat(OutputStream outputStream, float f) throws IOException {
        writeSwappedInteger(outputStream, Float.floatToIntBits(f));
    }

    public static void writeSwappedFloat(byte[] bArr, int i, float f) {
        writeSwappedInteger(bArr, i, Float.floatToIntBits(f));
    }

    public static void writeSwappedInteger(OutputStream outputStream, int i) throws IOException {
        outputStream.write((byte) (i & FunctionEval.FunctionID.EXTERNAL_FUNC));
        outputStream.write((byte) ((i >> 8) & FunctionEval.FunctionID.EXTERNAL_FUNC));
        outputStream.write((byte) ((i >> 16) & FunctionEval.FunctionID.EXTERNAL_FUNC));
        outputStream.write((byte) ((i >> 24) & FunctionEval.FunctionID.EXTERNAL_FUNC));
    }

    public static void writeSwappedInteger(byte[] bArr, int i, int i2) {
        bArr[i] = (byte) (i2 & FunctionEval.FunctionID.EXTERNAL_FUNC);
        bArr[i + 1] = (byte) ((i2 >> 8) & FunctionEval.FunctionID.EXTERNAL_FUNC);
        bArr[i + 2] = (byte) ((i2 >> 16) & FunctionEval.FunctionID.EXTERNAL_FUNC);
        bArr[i + 3] = (byte) ((i2 >> 24) & FunctionEval.FunctionID.EXTERNAL_FUNC);
    }

    public static void writeSwappedLong(OutputStream outputStream, long j) throws IOException {
        outputStream.write((byte) (j & 255));
        outputStream.write((byte) ((j >> 8) & 255));
        outputStream.write((byte) ((j >> 16) & 255));
        outputStream.write((byte) ((j >> 24) & 255));
        outputStream.write((byte) ((j >> 32) & 255));
        outputStream.write((byte) ((j >> 40) & 255));
        outputStream.write((byte) ((j >> 48) & 255));
        outputStream.write((byte) ((j >> 56) & 255));
    }

    public static void writeSwappedLong(byte[] bArr, int i, long j) {
        bArr[i] = (byte) (j & 255);
        bArr[i + 1] = (byte) ((j >> 8) & 255);
        bArr[i + 2] = (byte) ((j >> 16) & 255);
        bArr[i + 3] = (byte) ((j >> 24) & 255);
        bArr[i + 4] = (byte) ((j >> 32) & 255);
        bArr[i + 5] = (byte) ((j >> 40) & 255);
        bArr[i + 6] = (byte) ((j >> 48) & 255);
        bArr[i + 7] = (byte) ((j >> 56) & 255);
    }

    public static void writeSwappedShort(OutputStream outputStream, short s) throws IOException {
        outputStream.write((byte) (s & 255));
        outputStream.write((byte) ((s >> 8) & FunctionEval.FunctionID.EXTERNAL_FUNC));
    }

    public static void writeSwappedShort(byte[] bArr, int i, short s) {
        bArr[i] = (byte) (s & 255);
        bArr[i + 1] = (byte) ((s >> 8) & FunctionEval.FunctionID.EXTERNAL_FUNC);
    }
}
