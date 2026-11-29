package it.feio.android.omninotes.commons.utils;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class EqualityChecker {
    public static synchronized boolean check(Object obj, Object obj2) {
        boolean zEquals;
        try {
            if (obj != null) {
                zEquals = obj.equals(obj2);
            } else if (obj2 != null) {
                zEquals = obj2.equals(obj);
            } else {
                zEquals = true;
            }
        } catch (Throwable th) {
            throw th;
        }
        return zEquals;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0020  */
    /* JADX WARN: Code duplicated, block: B:18:0x0022  */
    public static synchronized boolean check(Object[] objArr, Object[] objArr2) {
        boolean z;
        z = objArr.length == objArr2.length;
        if (z) {
            for (int i = 0; i < objArr.length; i++) {
                Object obj = objArr[i];
                Object obj2 = objArr2[i];
                if (obj != null) {
                    if (z && obj.equals(obj2)) {
                        z = true;
                    } else {
                        z = false;
                    }
                } else if (obj2 != null) {
                    if (z && obj2.equals(obj)) {
                        z = true;
                    } else {
                        z = false;
                    }
                }
                if (!z) {
                    break;
                }
            }
        }
        return z;
    }
}
