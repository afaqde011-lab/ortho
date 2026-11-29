package org.acra.legacy;

import android.content.Context;
import com.facebook.internal.ServerProtocol;
import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.ArrayList;
import java.util.Arrays;
import org.acra.ACRA;
import org.acra.ReportField;
import org.acra.data.CrashReportData;
import org.acra.file.CrashReportPersister;
import org.acra.file.ReportLocator;
import org.acra.util.IOUtils;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes6.dex */
class ReportConverter {
    private static final int CONTINUE = 3;
    private static final int IGNORE = 5;
    private static final int KEY_DONE = 4;
    private static final int NONE = 0;
    private static final int SLASH = 1;
    private static final int UNICODE = 2;
    private final Context context;

    ReportConverter(Context context) {
        this.context = context;
    }

    void convert() throws Throwable {
        BufferedInputStream bufferedInputStream;
        Exception e;
        ACRA.log.i(ACRA.LOG_TAG, "Converting unsent ACRA reports to json");
        ReportLocator reportLocator = new ReportLocator(this.context);
        CrashReportPersister crashReportPersister = new CrashReportPersister();
        ArrayList<File> arrayList = new ArrayList();
        arrayList.addAll(Arrays.asList(reportLocator.getUnapprovedReports()));
        arrayList.addAll(Arrays.asList(reportLocator.getApprovedReports()));
        int i = 0;
        for (File file : arrayList) {
            BufferedInputStream bufferedInputStream2 = null;
            try {
                bufferedInputStream = new BufferedInputStream(new FileInputStream(file), 8192);
                try {
                    try {
                        CrashReportData crashReportDataLegacyLoad = legacyLoad(new InputStreamReader(bufferedInputStream, "ISO8859-1"));
                        if (crashReportDataLegacyLoad.containsKey(ReportField.REPORT_ID) && crashReportDataLegacyLoad.containsKey(ReportField.USER_CRASH_DATE)) {
                            crashReportPersister.store(crashReportDataLegacyLoad, file);
                            i++;
                        } else {
                            IOUtils.deleteFile(file);
                        }
                    } catch (Throwable th) {
                        th = th;
                        bufferedInputStream2 = bufferedInputStream;
                        IOUtils.safeClose(bufferedInputStream2);
                        throw th;
                    }
                } catch (Exception e2) {
                    e = e2;
                    try {
                        crashReportPersister.load(file);
                        if (ACRA.DEV_LOGGING) {
                            ACRA.log.d(ACRA.LOG_TAG, "Tried to convert already converted report file " + file.getPath() + ". Ignoring");
                        }
                    } catch (Exception unused) {
                        ACRA.log.w(ACRA.LOG_TAG, "Unable to read report file " + file.getPath() + ". Deleting", e);
                        IOUtils.deleteFile(file);
                    }
                }
            } catch (Exception e3) {
                bufferedInputStream = null;
                e = e3;
            } catch (Throwable th2) {
                th = th2;
                IOUtils.safeClose(bufferedInputStream2);
                throw th;
            }
            IOUtils.safeClose(bufferedInputStream);
        }
        ACRA.log.i(ACRA.LOG_TAG, "Converted " + i + " unsent reports");
    }

    /* JADX WARN: Code duplicated, block: B:106:0x0128 A[Catch: all -> 0x0185, TryCatch #0 {all -> 0x0185, blocks: (B:8:0x001d, B:13:0x002a, B:14:0x0031, B:19:0x0039, B:21:0x0045, B:22:0x0056, B:23:0x005d, B:28:0x0066, B:30:0x0069, B:33:0x0077, B:35:0x007f, B:39:0x008a, B:44:0x009a, B:45:0x00a1, B:127:0x014d, B:106:0x0128, B:97:0x0117, B:100:0x011e, B:140:0x016e), top: B:148:0x001d, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:108:0x012e  */
    /* JADX WARN: Code duplicated, block: B:110:0x0131  */
    /* JADX WARN: Code duplicated, block: B:112:0x0134 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:121:0x0144  */
    /* JADX WARN: Code duplicated, block: B:126:0x014b  */
    /* JADX WARN: Code duplicated, block: B:130:0x015b  */
    /* JADX WARN: Code duplicated, block: B:154:0x0160 A[EDGE_INSN: B:154:0x0160->B:132:0x0160 BREAK  A[LOOP:1: B:148:0x001d->B:191:0x001d], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:156:0x00a7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:157:0x0160 A[EDGE_INSN: B:157:0x0160->B:132:0x0160 BREAK  A[LOOP:1: B:148:0x001d->B:191:0x001d], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x0141 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:163:0x0157 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:169:0x0117 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:170:0x015c A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:174:0x00e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:175:0x00dd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:176:0x00e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:177:0x00c6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:182:0x00e7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:183:0x00d7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:184:0x00d4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:185:0x00d2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:186:0x00d0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:187:0x00cd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:188:0x00c5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:189:0x00bd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:190:0x00ab A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x00a9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x00af  */
    /* JADX WARN: Code duplicated, block: B:54:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:56:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:58:0x00bb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:70:0x00d9 A[PHI: r14
  0x00d9: PHI (r14v4 char) = (r14v1 char), (r14v1 char), (r14v5 char), (r14v6 char), (r14v7 char), (r14v8 char), (r14v9 char), (r14v1 char) binds: [B:120:0x0142, B:123:0x0147, B:69:0x00d7, B:68:0x00d4, B:67:0x00d2, B:66:0x00d0, B:65:0x00cd, B:63:0x00c5] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:74:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:75:0x00eb  */
    private synchronized CrashReportData legacyLoad(Reader reader) throws IOException {
        CrashReportData crashReportData;
        int i;
        int i2;
        int i3;
        char c;
        int i4;
        int i5;
        char[] cArr = new char[40];
        crashReportData = new CrashReportData();
        BufferedReader bufferedReader = new BufferedReader(reader, 8192);
        int i6 = -1;
        int i7 = 0;
        int i8 = -1;
        int i9 = 0;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (true) {
            boolean z = true;
            while (true) {
                try {
                    int i13 = bufferedReader.read();
                    if (i13 != i6) {
                        char c2 = (char) i13;
                        if (i9 == cArr.length) {
                            char[] cArr2 = new char[cArr.length * 2];
                            System.arraycopy(cArr, i7, cArr2, i7, i9);
                            cArr = cArr2;
                        }
                        if (i10 == 2) {
                            int iDigit = Character.digit(c2, 16);
                            if (iDigit >= 0) {
                                i12 = (i12 << 4) + iDigit;
                                i11++;
                                if (i11 < 4) {
                                }
                                i6 = -1;
                                i7 = 0;
                            } else if (i11 <= 4) {
                                throw new IllegalArgumentException("luni.09");
                            }
                            int i14 = i9 + 1;
                            cArr[i9] = (char) i12;
                            if (c2 == '\n' || c2 == 133) {
                                i9 = i14;
                                i10 = 0;
                                if (i10 == 1) {
                                    if (c2 != '\n') {
                                        if (i10 == 3) {
                                            break;
                                            break;
                                        }
                                        i10 = 5;
                                        i6 = -1;
                                        i7 = 0;
                                    } else {
                                        if (c2 == '\r') {
                                            break;
                                            break;
                                        }
                                        if (c2 != '!') {
                                        }
                                        i2 = -1;
                                        if (z) {
                                            while (true) {
                                                i3 = bufferedReader.read();
                                                if (i3 != i2) {
                                                    break;
                                                }
                                                i2 = -1;
                                            }
                                        } else {
                                            if (Character.isWhitespace(c2)) {
                                                if (i10 == 3) {
                                                    i10 = 5;
                                                }
                                                if (i9 == 0) {
                                                }
                                            } else {
                                                i4 = 5;
                                            }
                                            if (i10 != i4) {
                                                i5 = 4;
                                                i10 = 0;
                                            } else {
                                                i5 = 4;
                                                i10 = 0;
                                            }
                                            if (i10 == i5) {
                                                i8 = i9;
                                                i10 = 0;
                                            }
                                            cArr[i9] = c2;
                                            i9++;
                                            i6 = -1;
                                            i7 = 0;
                                            z = false;
                                        }
                                        i6 = -1;
                                        i7 = 0;
                                    }
                                } else {
                                    if (c2 == '\n') {
                                        if (c2 != '\r') {
                                            if (c2 != 'b') {
                                                c2 = '\b';
                                            } else if (c2 != 'f') {
                                                c2 = '\f';
                                            } else if (c2 != 'n') {
                                                c2 = '\n';
                                            } else if (c2 != 'r') {
                                                c2 = '\r';
                                            } else if (c2 != 133) {
                                                if (c2 != 't') {
                                                    c2 = '\t';
                                                } else if (c2 != 'u') {
                                                    i6 = -1;
                                                    i7 = 0;
                                                    i10 = 2;
                                                    i11 = 0;
                                                    i12 = 0;
                                                }
                                            }
                                            i5 = 4;
                                            i10 = 0;
                                            if (i10 == i5) {
                                                i8 = i9;
                                                i10 = 0;
                                            }
                                            cArr[i9] = c2;
                                            i9++;
                                            i6 = -1;
                                            i7 = 0;
                                            z = false;
                                        } else {
                                            i6 = -1;
                                            i7 = 0;
                                            i10 = 3;
                                        }
                                    }
                                    i6 = -1;
                                    i7 = 0;
                                    i10 = 5;
                                }
                            } else {
                                i9 = i14;
                                i6 = -1;
                            }
                            i7 = 0;
                            i10 = 0;
                        } else if (i10 == 1) {
                            if (c2 != '\n') {
                                if (i10 == 3) {
                                    break;
                                }
                                i10 = 5;
                                i6 = -1;
                                i7 = 0;
                            } else {
                                if (c2 == '\r') {
                                    break;
                                }
                                if (c2 != '!' || c2 == '#') {
                                    i2 = -1;
                                    if (z) {
                                        while (true) {
                                            i3 = bufferedReader.read();
                                            if (i3 != i2 || (c = (char) i3) == '\r' || c == '\n' || c == 133) {
                                                break;
                                                break;
                                                break;
                                                break;
                                            }
                                            i2 = -1;
                                        }
                                    } else {
                                        if (Character.isWhitespace(c2)) {
                                            if (i10 == 3) {
                                                i10 = 5;
                                            }
                                            if (i9 == 0 && i9 != i8) {
                                                i4 = 5;
                                                if (i10 != 5) {
                                                    i6 = -1;
                                                    if (i8 == -1) {
                                                        i7 = 0;
                                                        i10 = 4;
                                                    }
                                                }
                                            }
                                        } else {
                                            i4 = 5;
                                        }
                                        if (i10 != i4 || i10 == 3) {
                                            i5 = 4;
                                            i10 = 0;
                                        } else {
                                            i5 = 4;
                                        }
                                        if (i10 == i5) {
                                            i8 = i9;
                                            i10 = 0;
                                        }
                                        cArr[i9] = c2;
                                        i9++;
                                        i6 = -1;
                                        i7 = 0;
                                        z = false;
                                    }
                                    i6 = -1;
                                    i7 = 0;
                                } else if (c2 == ':' || c2 == '=') {
                                    if (i8 == -1) {
                                        i6 = -1;
                                        i8 = i9;
                                        i7 = 0;
                                        i10 = 0;
                                    } else {
                                        if (Character.isWhitespace(c2)) {
                                            if (i10 == 3) {
                                                i10 = 5;
                                            }
                                            if (i9 == 0) {
                                            }
                                            i6 = -1;
                                            i7 = 0;
                                        } else {
                                            i4 = 5;
                                        }
                                        if (i10 != i4) {
                                            i5 = 4;
                                            i10 = 0;
                                        } else {
                                            i5 = 4;
                                            i10 = 0;
                                        }
                                        if (i10 == i5) {
                                            i8 = i9;
                                            i10 = 0;
                                        }
                                        cArr[i9] = c2;
                                        i9++;
                                        i6 = -1;
                                        i7 = 0;
                                        z = false;
                                    }
                                } else if (c2 == '\\') {
                                    if (i10 == 4) {
                                        i8 = i9;
                                    }
                                    i6 = -1;
                                    i7 = 0;
                                    i10 = 1;
                                } else {
                                    if (c2 == 133) {
                                        break;
                                    }
                                    if (Character.isWhitespace(c2)) {
                                        if (i10 == 3) {
                                            i10 = 5;
                                        }
                                        if (i9 == 0) {
                                        }
                                        i6 = -1;
                                        i7 = 0;
                                    } else {
                                        i4 = 5;
                                    }
                                    if (i10 != i4) {
                                        i5 = 4;
                                        i10 = 0;
                                    } else {
                                        i5 = 4;
                                        i10 = 0;
                                    }
                                    if (i10 == i5) {
                                        i8 = i9;
                                        i10 = 0;
                                    }
                                    cArr[i9] = c2;
                                    i9++;
                                    i6 = -1;
                                    i7 = 0;
                                    z = false;
                                }
                            }
                        } else {
                            if (c2 == '\n') {
                                if (c2 != '\r') {
                                    if (c2 != 'b') {
                                        c2 = '\b';
                                    } else if (c2 != 'f') {
                                        c2 = '\f';
                                    } else if (c2 != 'n') {
                                        c2 = '\n';
                                    } else if (c2 != 'r') {
                                        c2 = '\r';
                                    } else if (c2 != 133) {
                                        if (c2 != 't') {
                                            c2 = '\t';
                                        } else if (c2 != 'u') {
                                            i6 = -1;
                                            i7 = 0;
                                            i10 = 2;
                                            i11 = 0;
                                            i12 = 0;
                                        }
                                    }
                                    i5 = 4;
                                    i10 = 0;
                                    if (i10 == i5) {
                                        i8 = i9;
                                        i10 = 0;
                                    }
                                    cArr[i9] = c2;
                                    i9++;
                                    i6 = -1;
                                    i7 = 0;
                                    z = false;
                                } else {
                                    i6 = -1;
                                    i7 = 0;
                                    i10 = 3;
                                }
                            }
                            i6 = -1;
                            i7 = 0;
                            i10 = 5;
                        }
                    } else {
                        if (i10 == 2 && i11 <= 4) {
                            throw new IllegalArgumentException("luni.08");
                        }
                        if (i8 == i6 && i9 > 0) {
                            i8 = i9;
                        }
                        if (i8 >= 0) {
                            String str = new String(cArr, i7, i9);
                            String strSubstring = str.substring(i8);
                            if (i10 == 1) {
                                strSubstring = strSubstring + "\u0000";
                            }
                            putKeyValue(crashReportData, str.substring(i7, i8), strSubstring);
                        }
                        IOUtils.safeClose(reader);
                        IOUtils.safeClose(bufferedReader);
                    }
                } catch (Throwable th) {
                    IOUtils.safeClose(bufferedReader);
                    throw th;
                }
            }
            if (i9 > 0 || (i9 == 0 && i8 == 0)) {
                i = -1;
                if (i8 == -1) {
                    i8 = i9;
                }
                i7 = 0;
                String str2 = new String(cArr, 0, i9);
                putKeyValue(crashReportData, str2.substring(0, i8), str2.substring(i8));
            } else {
                i = -1;
                i7 = 0;
            }
            i6 = i;
            i8 = i6;
            i9 = i7;
            i10 = i9;
        }
        return crashReportData;
    }

    private void putKeyValue(CrashReportData crashReportData, String str, String str2) {
        try {
            try {
                crashReportData.put(str, new JSONObject(str2));
            } catch (NumberFormatException unused) {
                str2.hashCode();
                if (str2.equals(ServerProtocol.DIALOG_RETURN_SCOPES_TRUE)) {
                    crashReportData.put(str, true);
                } else if (str2.equals("false")) {
                    crashReportData.put(str, false);
                } else {
                    crashReportData.put(str, str2);
                }
            }
        } catch (JSONException unused2) {
            crashReportData.put(str, Double.valueOf(str2).doubleValue());
        }
    }
}
