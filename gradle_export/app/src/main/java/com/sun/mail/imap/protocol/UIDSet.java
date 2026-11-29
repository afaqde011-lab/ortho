package com.sun.mail.imap.protocol;

import java.util.ArrayList;
import java.util.StringTokenizer;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: loaded from: classes5.dex */
public class UIDSet {
    public long end;
    public long start;

    public UIDSet() {
    }

    public UIDSet(long j, long j2) {
        this.start = j;
        this.end = j2;
    }

    public long size() {
        return (this.end - this.start) + 1;
    }

    public static UIDSet[] createUIDSets(long[] jArr) {
        if (jArr == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (i < jArr.length) {
            UIDSet uIDSet = new UIDSet();
            uIDSet.start = jArr[i];
            do {
                i++;
                if (i >= jArr.length) {
                    break;
                }
            } while (jArr[i] == jArr[i - 1] + 1);
            uIDSet.end = jArr[i - 1];
            arrayList.add(uIDSet);
        }
        return (UIDSet[]) arrayList.toArray(new UIDSet[arrayList.size()]);
    }

    public static UIDSet[] parseUIDSets(String str) {
        UIDSet uIDSet;
        if (str == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",:", true);
        loop0: while (true) {
            uIDSet = null;
            while (true) {
                try {
                    if (!stringTokenizer.hasMoreTokens()) {
                        break loop0;
                    }
                    String strNextToken = stringTokenizer.nextToken();
                    if (strNextToken.equals(",")) {
                        break;
                    }
                    if (!strNextToken.equals(":")) {
                        long j = Long.parseLong(strNextToken);
                        if (uIDSet != null) {
                            uIDSet.end = j;
                        } else {
                            uIDSet = new UIDSet(j, j);
                        }
                    }
                } catch (NumberFormatException unused) {
                }
            }
            if (uIDSet != null) {
                arrayList.add(uIDSet);
            }
        }
        if (uIDSet != null) {
            arrayList.add(uIDSet);
        }
        return (UIDSet[]) arrayList.toArray(new UIDSet[arrayList.size()]);
    }

    public static String toString(UIDSet[] uIDSetArr) {
        if (uIDSetArr == null) {
            return null;
        }
        if (uIDSetArr.length == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        int length = uIDSetArr.length;
        int i = 0;
        while (true) {
            UIDSet uIDSet = uIDSetArr[i];
            long j = uIDSet.start;
            long j2 = uIDSet.end;
            if (j2 > j) {
                sb.append(j);
                sb.append(AbstractJsonLexerKt.COLON);
                sb.append(j2);
            } else {
                sb.append(j);
            }
            i++;
            if (i < length) {
                sb.append(AbstractJsonLexerKt.COMMA);
            } else {
                return sb.toString();
            }
        }
    }

    public static long[] toArray(UIDSet[] uIDSetArr) {
        if (uIDSetArr == null) {
            return null;
        }
        long[] jArr = new long[(int) size(uIDSetArr)];
        int i = 0;
        for (UIDSet uIDSet : uIDSetArr) {
            long j = uIDSet.start;
            while (j <= uIDSet.end) {
                jArr[i] = j;
                j++;
                i++;
            }
        }
        return jArr;
    }

    public static long[] toArray(UIDSet[] uIDSetArr, long j) {
        if (uIDSetArr == null) {
            return null;
        }
        long[] jArr = new long[(int) size(uIDSetArr, j)];
        int i = 0;
        for (UIDSet uIDSet : uIDSetArr) {
            long j2 = uIDSet.start;
            while (j2 <= uIDSet.end && (j < 0 || j2 <= j)) {
                jArr[i] = j2;
                j2++;
                i++;
            }
        }
        return jArr;
    }

    public static long size(UIDSet[] uIDSetArr) {
        long size = 0;
        if (uIDSetArr != null) {
            for (UIDSet uIDSet : uIDSetArr) {
                size += uIDSet.size();
            }
        }
        return size;
    }

    private static long size(UIDSet[] uIDSetArr, long j) {
        if (uIDSetArr == null) {
            return 0L;
        }
        long size = 0;
        for (UIDSet uIDSet : uIDSetArr) {
            if (j < 0) {
                size += uIDSet.size();
            } else {
                long j2 = uIDSet.start;
                if (j2 <= j) {
                    long j3 = uIDSet.end;
                    size = j3 < j ? size + (j3 - j2) + 1 : size + (j - j2) + 1;
                }
            }
        }
        return size;
    }
}
