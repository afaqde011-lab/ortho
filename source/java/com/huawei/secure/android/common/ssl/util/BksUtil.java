package com.huawei.secure.android.common.ssl.util;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import androidx.transition.Transition$Impl26$;
import com.ibm.icu.lang.UCharacterEnums;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class BksUtil {
    private static final String a = "BksUtil";
    private static final String b = "com.huawei.hwid";
    private static final String c = "com.huawei.hwid";
    private static final String d = "com.huawei.hms";
    private static final String e = "com.huawei.hwid.tv";
    private static final String g = "files/hmsrootcas.bks";
    private static final String h = "4.0.2.300";
    private static final String i = "aegis";
    private static final String j = "hmsrootcas.bks";
    private static final long k = 604800000;
    private static final String l = "last_update_time";
    private static final String m = "B92825C2BD5D6D6D1E7F39EECD17843B7D9016F611136B75441BC6F4D3F00F05";
    private static final String n = "3517262215D8D3008CBF888750B6418EDC4D562AC33ED6874E0D73ABA667BC3C";
    private static final String q = "";
    private static final String r = "bks_hash";
    private static final Uri f = Uri.parse("content://com.huawei.hwid");
    private static final String o = "E49D5C2C0E11B3B1B96CA56C6DE2A14EC7DAB5CCC3B5F300D03E5B4DBA44F539";
    private static final String[] p = {"B92825C2BD5D6D6D1E7F39EECD17843B7D9016F611136B75441BC6F4D3F00F05", o};

    private BksUtil() {
    }

    private static int a(String str) {
        if (TextUtils.isEmpty(str)) {
            return -1;
        }
        File file = new File(str);
        if (file.exists()) {
            e.e(a, "The directory  has already exists");
            return 1;
        }
        if (file.mkdirs()) {
            e.a(a, "create directory  success");
            return 0;
        }
        e.b(a, "create directory  failed");
        return -1;
    }

    private static String a(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            return Transition$Impl26$.ExternalSyntheticApiModelOutline0.m(context).getFilesDir() + File.separator + i;
        }
        return context.getApplicationContext().getFilesDir() + File.separator + i;
    }

    private static String a(byte[] bArr) {
        if (bArr == null || bArr.length == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (byte b2 : bArr) {
            String hexString = Integer.toHexString(b2 & UCharacterEnums.ECharacterDirection.DIRECTIONALITY_UNDEFINED);
            if (hexString.length() == 1) {
                sb.append('0');
            }
            sb.append(hexString);
        }
        return sb.toString();
    }

    private static void a(InputStream inputStream, Context context) throws Throwable {
        if (inputStream == null || context == null) {
            return;
        }
        String strA = a(context);
        if (!new File(strA).exists()) {
            a(strA);
        }
        File file = new File(strA, "hmsrootcas.bks");
        if (file.exists()) {
            file.delete();
        }
        FileOutputStream fileOutputStream = null;
        try {
            try {
                e.c(a, "write output stream ");
                FileOutputStream fileOutputStream2 = new FileOutputStream(file);
                try {
                    byte[] bArr = new byte[2048];
                    while (true) {
                        int i2 = inputStream.read(bArr, 0, 2048);
                        if (i2 == -1) {
                            d.a((OutputStream) fileOutputStream2);
                            return;
                        }
                        fileOutputStream2.write(bArr, 0, i2);
                    }
                } catch (IOException unused) {
                    fileOutputStream = fileOutputStream2;
                    e.b(a, " IOException");
                    d.a((OutputStream) fileOutputStream);
                } catch (Throwable th) {
                    th = th;
                    fileOutputStream = fileOutputStream2;
                    d.a((OutputStream) fileOutputStream);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException unused2) {
        }
    }

    private static boolean a(int i2) {
        return i2 >= 40002300;
    }

    private static byte[] a(Context context, String str) {
        PackageInfo packageInfo;
        if (context == null || TextUtils.isEmpty(str)) {
            Log.e(a, "packageName is null or context is null");
            return new byte[0];
        }
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null && (packageInfo = packageManager.getPackageInfo(str, 64)) != null) {
                return packageInfo.signatures[0].toByteArray();
            }
        } catch (PackageManager.NameNotFoundException e2) {
            Log.e(a, "PackageManager.NameNotFoundException : " + e2.getMessage());
        } catch (Exception e3) {
            Log.e(a, "get pm exception : " + e3.getMessage());
        }
        return new byte[0];
    }

    private static String b(Context context) {
        return a(context) + File.separator + "hmsrootcas.bks";
    }

    private static String b(byte[] bArr) {
        if (bArr == null) {
            return "";
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            messageDigest.update(bArr);
            return a(messageDigest.digest());
        } catch (NoSuchAlgorithmException unused) {
            e.b(a, "inputstraem exception");
            return "";
        }
    }

    private static boolean b(Context context, String str) {
        return o.equalsIgnoreCase(c(a(context, str)));
    }

    private static boolean b(String str) {
        int i2;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        e.c(a, "hms version code is : " + str);
        String[] strArrSplit = str.split("\\.");
        String[] strArrSplit2 = h.split("\\.");
        int length = strArrSplit.length;
        int length2 = strArrSplit2.length;
        int iMax = Math.max(length, length2);
        int i3 = 0;
        while (i3 < iMax) {
            if (i3 < length) {
                try {
                    i2 = Integer.parseInt(strArrSplit[i3]);
                } catch (Exception e2) {
                    e.b(a, " exception : " + e2.getMessage());
                    return i3 >= length2;
                }
            } else {
                i2 = 0;
            }
            int i4 = i3 < length2 ? Integer.parseInt(strArrSplit2[i3]) : 0;
            if (i2 < i4) {
                return false;
            }
            if (i2 > i4) {
                return true;
            }
            i3++;
        }
        return true;
    }

    private static String c(byte[] bArr) {
        if (bArr != null && bArr.length != 0) {
            try {
                return a(MessageDigest.getInstance("SHA-256").digest(bArr));
            } catch (NoSuchAlgorithmException e2) {
                Log.e(a, "NoSuchAlgorithmException" + e2.getMessage());
            }
        }
        return "";
    }

    private static boolean c(Context context) {
        return new File(a(context) + File.separator + "hmsrootcas.bks").exists();
    }

    private static boolean c(Context context, String str) {
        byte[] bArrA = a(context, str);
        for (String str2 : p) {
            if (str2.equalsIgnoreCase(c(bArrA))) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v17 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v19 */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v0 */
    public static synchronized InputStream getBksFromTss(Context context) {
        ?? r0;
        ByteArrayInputStream byteArrayInputStream;
        ?? r3;
        ?? r1;
        InputStream inputStream;
        e.c(a, "get bks from tss begin");
        if (context != null) {
            ContextUtil.setContext(context);
        }
        Context contextUtil = ContextUtil.getInstance();
        ?? r2 = 0;
        byteArrayInputStream = null;
        ByteArrayInputStream byteArrayInputStream2 = null;
        if (contextUtil == null) {
            e.b(a, "context is null");
            return null;
        }
        boolean zB = b(f.a("com.huawei.hwid"));
        ?? r4 = zB;
        if (!zB) {
            boolean zB2 = b(f.a("com.huawei.hms"));
            r4 = zB2;
            if (!zB2) {
                e.b(a, "hms version code is too low : " + f.a("com.huawei.hwid"));
                return null;
            }
        }
        boolean zC = c(contextUtil, "com.huawei.hwid");
        boolean z = zC;
        if (!zC) {
            boolean zB3 = b(contextUtil, "com.huawei.hms");
            z = zB3;
            if (!zB3) {
                e.b(a, "hms sign error");
                return null;
            }
        }
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                InputStream inputStreamOpenInputStream = contextUtil.getContentResolver().openInputStream(Uri.withAppendedPath(f, g));
                try {
                    byte[] bArr = new byte[1024];
                    try {
                        while (true) {
                            int i2 = inputStreamOpenInputStream.read(bArr);
                            if (i2 <= -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, i2);
                            e.b(a, "Get bks from HMS_VERSION_CODE exception : No content provider" + e.getMessage());
                            d.a(inputStream);
                            d.a((OutputStream) byteArrayOutputStream);
                            d.a((InputStream) byteArrayInputStream2);
                            return getFilesBksIS(contextUtil);
                        }
                        String strA = g.a(r, "", contextUtil);
                        String strB = b(byteArrayOutputStream.toByteArray());
                        if (c(contextUtil) && strA.equals(strB)) {
                            e.c(a, "bks not update");
                        } else {
                            e.c(a, "update bks and sp");
                            a(byteArrayInputStream, contextUtil);
                            g.b(r, strB, contextUtil);
                        }
                        d.a(inputStreamOpenInputStream);
                        d.a((OutputStream) byteArrayOutputStream);
                        d.a((InputStream) byteArrayInputStream);
                    } catch (Exception e2) {
                        e = e2;
                        byteArrayInputStream2 = byteArrayInputStream;
                        inputStream = inputStreamOpenInputStream;
                        e.b(a, "Get bks from HMS_VERSION_CODE exception : No content provider" + e.getMessage());
                        d.a(inputStream);
                        d.a((OutputStream) byteArrayOutputStream);
                        d.a((InputStream) byteArrayInputStream2);
                    } catch (Throwable th) {
                        th = th;
                        r1 = byteArrayOutputStream;
                        r3 = inputStreamOpenInputStream;
                        d.a((InputStream) r3);
                        d.a((OutputStream) r1);
                        d.a((InputStream) byteArrayInputStream);
                        throw th;
                    }
                    byteArrayOutputStream.flush();
                    byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream.toByteArray());
                } catch (Exception e3) {
                    e = e3;
                    inputStream = inputStreamOpenInputStream;
                }
            } catch (Exception e4) {
                e = e4;
                inputStream = null;
            } catch (Throwable th2) {
                th = th2;
                r0 = byteArrayOutputStream;
                byteArrayInputStream = null;
                r3 = r2;
                r1 = r0;
                d.a((InputStream) r3);
                d.a((OutputStream) r1);
                d.a((InputStream) byteArrayInputStream);
                throw th;
            }
            return getFilesBksIS(contextUtil);
        } catch (Throwable th3) {
            th = th3;
            r2 = r4;
            r0 = z;
        }
    }

    public static InputStream getFilesBksIS(Context context) {
        if (!c(context)) {
            return null;
        }
        e.c(a, "getFilesBksIS ");
        try {
            return new FileInputStream(b(context));
        } catch (FileNotFoundException unused) {
            e.b(a, "FileNotFoundExceptio: ");
            return null;
        }
    }
}
