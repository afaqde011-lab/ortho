package javax.mail.internet;

import com.ibm.icu.impl.locale.BaseLocale;
import java.util.concurrent.atomic.AtomicInteger;
import javax.mail.Session;

/* JADX INFO: loaded from: classes5.dex */
class UniqueValue {
    private static AtomicInteger id = new AtomicInteger();

    UniqueValue() {
    }

    public static String getUniqueBoundaryValue() {
        StringBuilder sb = new StringBuilder();
        long jHashCode = sb.hashCode();
        sb.append("----=_Part_");
        sb.append(id.getAndIncrement());
        sb.append(BaseLocale.SEP);
        sb.append(jHashCode);
        sb.append('.');
        sb.append(System.currentTimeMillis());
        return sb.toString();
    }

    public static String getUniqueMessageIDValue(Session session) {
        String strSubstring;
        InternetAddress localAddress = InternetAddress.getLocalAddress(session);
        if (localAddress != null) {
            strSubstring = localAddress.getAddress();
        } else {
            strSubstring = "javamailuser@localhost";
        }
        int iLastIndexOf = strSubstring.lastIndexOf(64);
        if (iLastIndexOf >= 0) {
            strSubstring = strSubstring.substring(iLastIndexOf);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(sb.hashCode());
        sb.append('.');
        sb.append(id.getAndIncrement());
        sb.append('.');
        sb.append(System.currentTimeMillis());
        sb.append(strSubstring);
        return sb.toString();
    }
}
