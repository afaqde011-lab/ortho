package com.huawei.secure.android.common.util;

import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import com.ibm.icu.text.UnicodeSet$$ExternalSyntheticApiModelOutline0;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.Charset;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes4.dex */
public class ZipUtil {
    private static final String a = "ZipUtil";
    private static final int b = 104857600;
    private static final int c = 100;
    private static final int d = 4096;
    private static final String e = "..";
    private static final String[] f = {"..\\", "../", "./", ".\\.\\", "%00", "..%2F", "..%5C", ".%2F"};

    /* JADX WARN: Code duplicated, block: B:114:0x01b5  */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    private static List<File> a(File file, File file2, long j, boolean z, boolean z2) throws Throwable {
        String str;
        boolean z3;
        boolean z4;
        ZipFile zipFileM;
        boolean z5;
        BufferedInputStream bufferedInputStream;
        BufferedOutputStream bufferedOutputStream;
        File file3 = file;
        File file4 = file2;
        ZipFile zipFile = null;
        fileOutputStream = null;
        FileOutputStream fileOutputStream = null;
        zipFile = null;
        if (file3 == null || file4 == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        String str2 = a;
        boolean z6 = true;
        try {
            if (z2) {
                LogsUtil.i(a, "not a utf8 zip file, use gbk open zip file : " + file3);
                UnicodeSet$$ExternalSyntheticApiModelOutline0.m7592m();
                zipFileM = UnicodeSet$$ExternalSyntheticApiModelOutline0.m(file3, Charset.forName("GBK"));
            } else {
                zipFileM = new ZipFile(file3);
            }
            ZipFile zipFile2 = zipFileM;
            try {
                try {
                    Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                    boolean z7 = true;
                    int i = 0;
                    while (true) {
                        try {
                            if (!enumerationEntries.hasMoreElements()) {
                                z5 = z7;
                                break;
                            }
                            try {
                                ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                                String name = zipEntryNextElement.getName();
                                if (!TextUtils.isEmpty(name)) {
                                    String strNormalize = Normalizer.normalize(name, Normalizer.Form.NFKC);
                                    if (e(strNormalize)) {
                                        Log.e(str2, "zipPath is a invalid path: " + d(strNormalize));
                                        z5 = false;
                                        break;
                                    }
                                    File file5 = new File(file4, strNormalize.replaceAll("\\\\", "/"));
                                    if (z && file5.exists() && file5.isFile()) {
                                        e(file5);
                                    }
                                    arrayList.add(file5);
                                    if (zipEntryNextElement.isDirectory()) {
                                        if (!a(file5)) {
                                            IOUtil.closeSecure(zipFile2);
                                            a(arrayList);
                                            return null;
                                        }
                                    } else {
                                        if (!b(file5)) {
                                            IOUtil.closeSecure(zipFile2);
                                            a(arrayList);
                                            return null;
                                        }
                                        try {
                                            bufferedInputStream = new BufferedInputStream(zipFile2.getInputStream(zipEntryNextElement));
                                            try {
                                                FileOutputStream fileOutputStream2 = new FileOutputStream(file5);
                                                try {
                                                    bufferedOutputStream = new BufferedOutputStream(fileOutputStream2);
                                                    try {
                                                        byte[] bArr = new byte[1024];
                                                        while (true) {
                                                            int i2 = bufferedInputStream.read(bArr);
                                                            if (i2 == -1) {
                                                                str = str2;
                                                                break;
                                                            }
                                                            i += i2;
                                                            String str3 = str2;
                                                            if (i > j) {
                                                                str = str3;
                                                                try {
                                                                    Log.e(str, "unzipFileNew: over than top size");
                                                                    z7 = false;
                                                                    break;
                                                                } catch (Throwable th) {
                                                                    th = th;
                                                                    fileOutputStream = fileOutputStream2;
                                                                    IOUtil.closeSecure((InputStream) bufferedInputStream);
                                                                    IOUtil.closeSecure((OutputStream) bufferedOutputStream);
                                                                    IOUtil.closeSecure((OutputStream) fileOutputStream);
                                                                    throw th;
                                                                }
                                                            }
                                                            try {
                                                                bufferedOutputStream.write(bArr, 0, i2);
                                                                str2 = str3;
                                                            } catch (Throwable th2) {
                                                                th = th2;
                                                                fileOutputStream = fileOutputStream2;
                                                                IOUtil.closeSecure((InputStream) bufferedInputStream);
                                                                IOUtil.closeSecure((OutputStream) bufferedOutputStream);
                                                                IOUtil.closeSecure((OutputStream) fileOutputStream);
                                                                throw th;
                                                            }
                                                        }
                                                        z3 = false;
                                                        try {
                                                            IOUtil.closeSecure((InputStream) bufferedInputStream);
                                                            IOUtil.closeSecure((OutputStream) bufferedOutputStream);
                                                            IOUtil.closeSecure((OutputStream) fileOutputStream2);
                                                        } catch (IOException e2) {
                                                            e = e2;
                                                        }
                                                    } catch (Throwable th3) {
                                                        th = th3;
                                                    }
                                                } catch (Throwable th4) {
                                                    th = th4;
                                                    bufferedOutputStream = null;
                                                }
                                            } catch (Throwable th5) {
                                                th = th5;
                                                bufferedOutputStream = null;
                                            }
                                        } catch (Throwable th6) {
                                            th = th6;
                                            bufferedInputStream = null;
                                            bufferedOutputStream = null;
                                        }
                                    }
                                    str2 = str;
                                    zipFile = zipFile2;
                                    try {
                                        Log.e(str, "unzip new IOException : " + e.getMessage());
                                        IOUtil.closeSecure(zipFile);
                                        a(arrayList);
                                        return arrayList;
                                    } catch (Throwable th7) {
                                        th = th7;
                                        z4 = z3;
                                        z6 = z4;
                                        IOUtil.closeSecure(zipFile);
                                        if (!z6) {
                                            a(arrayList);
                                        }
                                        throw th;
                                    }
                                }
                                str = str2;
                            } catch (IllegalArgumentException e3) {
                                str = str2;
                                LogsUtil.i(str, "not a utf8 zip file, IllegalArgumentException : " + e3.getMessage());
                                if (Build.VERSION.SDK_INT >= 24) {
                                    List<File> listA = a(file3, file4, j, z, true);
                                    IOUtil.closeSecure(zipFile2);
                                    if (!z7) {
                                        a(arrayList);
                                    }
                                    return listA;
                                }
                                LogsUtil.e(str, "File is not a utf8 zip file and Build.VERSION_CODES < 24");
                            }
                            file3 = file;
                            file4 = file2;
                            str2 = str;
                        } catch (Throwable th8) {
                            th = th8;
                            zipFile = zipFile2;
                            z4 = z7;
                            z6 = z4;
                            IOUtil.closeSecure(zipFile);
                            if (!z6) {
                                a(arrayList);
                            }
                            throw th;
                        }
                    }
                    IOUtil.closeSecure(zipFile2);
                    if (!z5) {
                        a(arrayList);
                    }
                } catch (Throwable th9) {
                    th = th9;
                    z4 = true;
                    zipFile = zipFile2;
                }
            } catch (IOException e4) {
                e = e4;
                str = str2;
                z3 = false;
            }
        } catch (IOException e5) {
            e = e5;
            str = a;
            z3 = false;
        } catch (Throwable th10) {
            th = th10;
            IOUtil.closeSecure(zipFile);
            if (!z6) {
                a(arrayList);
            }
            throw th;
        }
        return arrayList;
    }

    private static boolean b(File file) {
        if (file == null) {
            return false;
        }
        if (file.exists()) {
            return file.isFile();
        }
        if (!a(file.getParentFile())) {
            return false;
        }
        try {
            return file.createNewFile();
        } catch (IOException unused) {
            Log.e(a, "createOrExistsFile IOException ");
            return false;
        }
    }

    private static File c(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return b(str);
    }

    private static String d(String str) {
        int iLastIndexOf;
        return (TextUtils.isEmpty(str) || (iLastIndexOf = str.lastIndexOf(File.separator)) == -1) ? str : str.substring(iLastIndexOf + 1);
    }

    private static void e(File file) {
        if (file == null) {
            return;
        }
        if (file.isFile()) {
            c(file);
            return;
        }
        if (file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                c(file);
                return;
            }
            for (File file2 : fileArrListFiles) {
                e(file2);
            }
            c(file);
        }
    }

    @Deprecated
    public static boolean unZip(String str, String str2, boolean z) throws SecurityCommonException {
        return unZip(str, str2, 104857600L, 100, z);
    }

    public static List<File> unZipNew(String str, String str2, boolean z) throws SecurityCommonException {
        return unZipNew(str, str2, 104857600L, 100, z);
    }

    private static void c(File file) {
        if (file == null || file.delete()) {
            return;
        }
        LogsUtil.e(a, "delete file error");
    }

    /* JADX WARN: Code duplicated, block: B:92:0x0161  */
    /* JADX WARN: Multi-variable type inference failed */
    @Deprecated
    public static boolean unZip(String str, String str2, long j, int i, boolean z) throws Throwable {
        ZipInputStream zipInputStream;
        BufferedOutputStream bufferedOutputStream;
        FileOutputStream fileOutputStream;
        int i2;
        FileOutputStream fileOutputStream2;
        FileInputStream fileInputStream;
        boolean z2;
        FileOutputStream fileOutputStream3;
        String strSubstring = str2;
        int i3 = 0;
        if (!a(str, str2, j, i)) {
            return false;
        }
        if (strSubstring.endsWith(File.separator) && strSubstring.length() > File.separator.length()) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - File.separator.length());
        }
        int i4 = 4096;
        byte[] bArr = new byte[4096];
        ArrayList arrayList = new ArrayList();
        FileInputStream fileInputStream2 = null;
        BufferedOutputStream bufferedOutputStream2 = null;
        fileInputStream2 = null;
        try {
            fileInputStream = new FileInputStream(str);
            try {
                zipInputStream = new ZipInputStream(new BufferedInputStream(fileInputStream));
                int i5 = 0;
                int i6 = 1;
                fileOutputStream2 = null;
                try {
                    while (true) {
                        try {
                            try {
                                ZipEntry nextEntry = zipInputStream.getNextEntry();
                                if (nextEntry == null) {
                                    i2 = i3;
                                    break;
                                }
                                String strReplaceAll = nextEntry.getName().replaceAll("\\\\", "/");
                                File file = new File(strSubstring, strReplaceAll);
                                String strNormalize = Normalizer.normalize(strReplaceAll, Normalizer.Form.NFKC);
                                if (e(strNormalize)) {
                                    Log.e(a, "zipPath is a invalid path: " + d(strNormalize));
                                    i2 = i3;
                                    i6 = i2;
                                    break;
                                }
                                if (z && file.exists() && file.isFile()) {
                                    e(file);
                                }
                                if (nextEntry.isDirectory()) {
                                    d(file);
                                    arrayList.add(file);
                                    i2 = i3;
                                } else {
                                    File parentFile = file.getParentFile();
                                    if (parentFile != null && !parentFile.exists()) {
                                        d(parentFile);
                                    }
                                    fileOutputStream = new FileOutputStream(file);
                                    try {
                                        bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                                        while (true) {
                                            try {
                                                try {
                                                    int i7 = zipInputStream.read(bArr, i3, i4);
                                                    if (i7 == -1) {
                                                        i2 = i3;
                                                        break;
                                                    }
                                                    i5 += i7;
                                                    if (i5 > j) {
                                                        try {
                                                            Log.e(a, "unzip  over than top size");
                                                            i2 = 0;
                                                            i6 = 0;
                                                            break;
                                                        } catch (IOException e2) {
                                                            e = e2;
                                                            fileOutputStream3 = fileOutputStream;
                                                            i2 = 0;
                                                            fileOutputStream = fileOutputStream3;
                                                            fileInputStream2 = fileInputStream;
                                                            LogsUtil.e(a, "Unzip IOException : " + e.getMessage());
                                                            z2 = i2;
                                                            fileInputStream = fileInputStream2;
                                                            bufferedOutputStream2 = bufferedOutputStream;
                                                            fileOutputStream2 = fileOutputStream;
                                                            a(fileInputStream, bufferedOutputStream2, zipInputStream, fileOutputStream2);
                                                            if (z2 == 0) {
                                                                a(arrayList);
                                                            }
                                                            return z2;
                                                        }
                                                    }
                                                    bufferedOutputStream.write(bArr, 0, i7);
                                                    i3 = 0;
                                                    i4 = 4096;
                                                } catch (Throwable th) {
                                                    th = th;
                                                    fileInputStream2 = fileInputStream;
                                                    a(fileInputStream2, bufferedOutputStream, zipInputStream, fileOutputStream);
                                                    throw th;
                                                }
                                            } catch (IOException e3) {
                                                e = e3;
                                                i2 = i3;
                                            }
                                        }
                                        try {
                                            arrayList.add(file);
                                            bufferedOutputStream.flush();
                                            IOUtil.closeSecure((OutputStream) bufferedOutputStream);
                                            IOUtil.closeSecure((OutputStream) fileOutputStream);
                                            bufferedOutputStream2 = bufferedOutputStream;
                                            fileOutputStream2 = fileOutputStream;
                                        } catch (IOException e4) {
                                            e = e4;
                                            fileOutputStream3 = fileOutputStream;
                                            fileOutputStream = fileOutputStream3;
                                            fileInputStream2 = fileInputStream;
                                            LogsUtil.e(a, "Unzip IOException : " + e.getMessage());
                                            z2 = i2;
                                            fileInputStream = fileInputStream2;
                                            bufferedOutputStream2 = bufferedOutputStream;
                                            fileOutputStream2 = fileOutputStream;
                                            a(fileInputStream, bufferedOutputStream2, zipInputStream, fileOutputStream2);
                                            if (z2 == 0) {
                                                a(arrayList);
                                            }
                                            return z2;
                                        }
                                    } catch (IOException e5) {
                                        e = e5;
                                        i2 = i3;
                                    } catch (Throwable th2) {
                                        th = th2;
                                        bufferedOutputStream = bufferedOutputStream2;
                                        fileInputStream2 = fileInputStream;
                                        a(fileInputStream2, bufferedOutputStream, zipInputStream, fileOutputStream);
                                        throw th;
                                    }
                                }
                                try {
                                    zipInputStream.closeEntry();
                                    i3 = i2;
                                    i4 = 4096;
                                } catch (IOException e6) {
                                    e = e6;
                                    FileOutputStream fileOutputStream4 = fileOutputStream2;
                                    bufferedOutputStream = bufferedOutputStream2;
                                    fileOutputStream3 = fileOutputStream4;
                                    fileOutputStream = fileOutputStream3;
                                    fileInputStream2 = fileInputStream;
                                    LogsUtil.e(a, "Unzip IOException : " + e.getMessage());
                                    z2 = i2;
                                    fileInputStream = fileInputStream2;
                                    bufferedOutputStream2 = bufferedOutputStream;
                                    fileOutputStream2 = fileOutputStream;
                                    a(fileInputStream, bufferedOutputStream2, zipInputStream, fileOutputStream2);
                                    if (z2 == 0) {
                                        a(arrayList);
                                    }
                                    return z2;
                                }
                                fileOutputStream = fileOutputStream2;
                                bufferedOutputStream = bufferedOutputStream2;
                                fileInputStream2 = fileInputStream;
                                try {
                                    LogsUtil.e(a, "Unzip IOException : " + e.getMessage());
                                    z2 = i2;
                                    fileInputStream = fileInputStream2;
                                    bufferedOutputStream2 = bufferedOutputStream;
                                    fileOutputStream2 = fileOutputStream;
                                    a(fileInputStream, bufferedOutputStream2, zipInputStream, fileOutputStream2);
                                    if (z2 == 0) {
                                        a(arrayList);
                                    }
                                    return z2;
                                } catch (Throwable th3) {
                                    th = th3;
                                    a(fileInputStream2, bufferedOutputStream, zipInputStream, fileOutputStream);
                                    throw th;
                                }
                            } catch (IOException e7) {
                                e = e7;
                                i2 = i3;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            fileOutputStream = fileOutputStream2;
                        }
                    }
                    IOUtil.closeSecure((InputStream) zipInputStream);
                    IOUtil.closeSecure((InputStream) fileInputStream);
                    z2 = i6;
                } catch (IOException e8) {
                    e = e8;
                    fileOutputStream = fileOutputStream2;
                    bufferedOutputStream = bufferedOutputStream2;
                    fileInputStream2 = fileInputStream;
                    LogsUtil.e(a, "Unzip IOException : " + e.getMessage());
                    z2 = i2;
                    fileInputStream = fileInputStream2;
                    bufferedOutputStream2 = bufferedOutputStream;
                    fileOutputStream2 = fileOutputStream;
                }
            } catch (IOException e9) {
                e = e9;
                i2 = 0;
                zipInputStream = null;
                bufferedOutputStream = null;
                fileOutputStream = null;
            } catch (Throwable th5) {
                th = th5;
                zipInputStream = null;
                bufferedOutputStream = null;
                fileOutputStream = null;
            }
        } catch (IOException e10) {
            e = e10;
            i2 = 0;
            zipInputStream = null;
            bufferedOutputStream = null;
            fileOutputStream = null;
        } catch (Throwable th6) {
            th = th6;
            zipInputStream = null;
            bufferedOutputStream = null;
            fileOutputStream = null;
        }
        a(fileInputStream, bufferedOutputStream2, zipInputStream, fileOutputStream2);
        if (z2 == 0) {
            a(arrayList);
        }
        return z2;
    }

    public static List<File> unZipNew(String str, String str2, long j, int i, boolean z) throws SecurityCommonException {
        if (!a(str, str2, j, i)) {
            return null;
        }
        if (str2.endsWith(File.separator) && str2.length() > File.separator.length()) {
            str2 = str2.substring(0, str2.length() - File.separator.length());
        }
        return a(c(str), c(str2), j, z, false);
    }

    private static void d(File file) {
        if (file == null || file.exists() || file.mkdirs()) {
            return;
        }
        LogsUtil.e(a, "mkdirs error , files exists or IOException.");
    }

    private static File b(String str) {
        a(str);
        return new File(str);
    }

    private static boolean e(String str) {
        if (TextUtils.isEmpty(str)) {
            Log.e(a, "isContainInvalidStr: name is null");
            return false;
        }
        if (str.equals(e)) {
            return true;
        }
        for (String str2 : f) {
            if (str.contains(str2)) {
                return true;
            }
        }
        return false;
    }

    private static void a(String str) {
        if (TextUtils.isEmpty(str) || !e(str)) {
            return;
        }
        Log.e(a, "IllegalArgumentException--path is not a standard path");
        throw new IllegalArgumentException("path is not a standard path");
    }

    private static boolean a(File file) {
        if (file == null) {
            return false;
        }
        if (file.exists()) {
            return file.isDirectory();
        }
        return file.mkdirs();
    }

    private static boolean a(String str, long j, int i, boolean z) {
        ZipFile zipFileM;
        ZipFile zipFile = null;
        boolean z2 = false;
        try {
            try {
                try {
                    if (!z) {
                        zipFileM = new ZipFile(str);
                    } else {
                        LogsUtil.i(a, "not a utf8 zip file, use gbk open zip file : " + str);
                        UnicodeSet$$ExternalSyntheticApiModelOutline0.m7592m();
                        zipFileM = UnicodeSet$$ExternalSyntheticApiModelOutline0.m(str, Charset.forName("GBK"));
                    }
                    ZipFile zipFile2 = zipFileM;
                    Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                    long size = 0;
                    int i2 = 0;
                    boolean zA = true;
                    while (true) {
                        if (enumerationEntries.hasMoreElements()) {
                            try {
                                ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                                size += zipEntryNextElement.getSize();
                                i2++;
                                if (e(zipEntryNextElement.getName()) || i2 >= i || size > j || zipEntryNextElement.getSize() == -1) {
                                    LogsUtil.e(a, "File name is invalid or too many files or too big");
                                    zipFile2.close();
                                    return z2;
                                }
                            } catch (IllegalArgumentException e2) {
                                LogsUtil.i(a, "not a utf8 zip file, IllegalArgumentException : " + e2.getMessage());
                                if (Build.VERSION.SDK_INT >= 24) {
                                    zA = a(str, j, i, true);
                                    z2 = zA;
                                    zipFile2.close();
                                    return z2;
                                }
                                LogsUtil.e(a, "File is not a utf8 zip file and Build.VERSION_CODES < 24");
                                zA = false;
                            }
                        }
                        z2 = zA;
                        zipFile2.close();
                        return z2;
                    }
                } catch (IOException e3) {
                    LogsUtil.e(a, "not a valid zip file, IOException : " + e3.getMessage());
                    if (0 != 0) {
                        zipFile.close();
                    }
                    return z2;
                }
            } catch (Throwable th) {
                if (0 != 0) {
                    try {
                        zipFile.close();
                    } catch (IOException unused) {
                        LogsUtil.e(a, "close zipFile IOException ");
                    }
                }
                throw th;
            }
        } catch (IOException unused2) {
            LogsUtil.e(a, "close zipFile IOException ");
        }
    }

    private static boolean a(String str, String str2, long j, int i) throws SecurityCommonException {
        if (!TextUtils.isEmpty(str) && !e(str)) {
            if (!TextUtils.isEmpty(str2) && !e(str2)) {
                if (a(str, j, i, false)) {
                    return true;
                }
                LogsUtil.e(a, "zip file contains valid chars or too many files");
                throw new SecurityCommonException("unsecure zipfile!");
            }
            LogsUtil.e(a, "target directory is not valid");
            return false;
        }
        LogsUtil.e(a, "zip file is not valid");
        return false;
    }

    private static boolean a(List<File> list) {
        try {
            Iterator<File> it2 = list.iterator();
            while (it2.hasNext()) {
                e(it2.next());
            }
            return true;
        } catch (Exception e2) {
            LogsUtil.e(a, "unzip fail delete file failed" + e2.getMessage());
            return false;
        }
    }

    private static void a(FileInputStream fileInputStream, BufferedOutputStream bufferedOutputStream, ZipInputStream zipInputStream, FileOutputStream fileOutputStream) {
        IOUtil.closeSecure((InputStream) fileInputStream);
        IOUtil.closeSecure((OutputStream) bufferedOutputStream);
        IOUtil.closeSecure((InputStream) zipInputStream);
        IOUtil.closeSecure((OutputStream) fileOutputStream);
    }
}
