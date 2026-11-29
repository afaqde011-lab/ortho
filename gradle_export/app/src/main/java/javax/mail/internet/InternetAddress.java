package javax.mail.internet;

import com.sun.mail.util.PropUtil;
import java.io.UnsupportedEncodingException;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Locale;
import java.util.StringTokenizer;
import javax.mail.Address;
import javax.mail.Session;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.apache.http.HttpHeaders;
import org.apache.http.message.TokenParser;

/* JADX INFO: loaded from: classes5.dex */
public class InternetAddress extends Address implements Cloneable {
    private static final long serialVersionUID = -7507595530758302903L;
    private static final String specialsNoDot = "()<>,;:\\\"[]@";
    private static final String specialsNoDotNoAt = "()<>,;:\\\"[]";
    protected String address;
    protected String encodedPersonal;
    protected String personal;
    private static final boolean ignoreBogusGroupName = PropUtil.getBooleanSystemProperty("mail.mime.address.ignorebogusgroupname", true);
    private static final boolean useCanonicalHostName = PropUtil.getBooleanSystemProperty("mail.mime.address.usecanonicalhostname", true);
    private static final boolean allowUtf8 = PropUtil.getBooleanSystemProperty("mail.mime.allowutf8", false);
    private static final String rfc822phrase = HeaderTokenizer.RFC822.replace(TokenParser.SP, (char) 0).replace('\t', (char) 0);

    public InternetAddress() {
    }

    public InternetAddress(String str) throws AddressException {
        InternetAddress[] internetAddressArr = parse(str, true);
        if (internetAddressArr.length != 1) {
            throw new AddressException("Illegal address", str);
        }
        InternetAddress internetAddress = internetAddressArr[0];
        this.address = internetAddress.address;
        this.personal = internetAddress.personal;
        this.encodedPersonal = internetAddress.encodedPersonal;
    }

    public InternetAddress(String str, boolean z) throws AddressException {
        this(str);
        if (z) {
            if (isGroup()) {
                getGroup(true);
            } else {
                checkAddress(this.address, true, true);
            }
        }
    }

    public InternetAddress(String str, String str2) throws UnsupportedEncodingException {
        this(str, str2, null);
    }

    public InternetAddress(String str, String str2, String str3) throws UnsupportedEncodingException {
        this.address = str;
        setPersonal(str2, str3);
    }

    public Object clone() {
        try {
            return (InternetAddress) super.clone();
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }

    @Override // javax.mail.Address
    public String getType() {
        return "rfc822";
    }

    public void setAddress(String str) {
        this.address = str;
    }

    public void setPersonal(String str, String str2) throws UnsupportedEncodingException {
        this.personal = str;
        if (str != null) {
            this.encodedPersonal = MimeUtility.encodeWord(str, str2, null);
        } else {
            this.encodedPersonal = null;
        }
    }

    public void setPersonal(String str) throws UnsupportedEncodingException {
        this.personal = str;
        if (str != null) {
            this.encodedPersonal = MimeUtility.encodeWord(str);
        } else {
            this.encodedPersonal = null;
        }
    }

    public String getAddress() {
        return this.address;
    }

    public String getPersonal() {
        String str = this.personal;
        if (str != null) {
            return str;
        }
        String str2 = this.encodedPersonal;
        if (str2 == null) {
            return null;
        }
        try {
            String strDecodeText = MimeUtility.decodeText(str2);
            this.personal = strDecodeText;
            return strDecodeText;
        } catch (Exception unused) {
            return this.encodedPersonal;
        }
    }

    @Override // javax.mail.Address
    public String toString() {
        String str;
        String str2 = this.address;
        if (str2 == null) {
            str2 = "";
        }
        if (this.encodedPersonal == null && (str = this.personal) != null) {
            try {
                this.encodedPersonal = MimeUtility.encodeWord(str);
            } catch (UnsupportedEncodingException unused) {
            }
        }
        if (this.encodedPersonal != null) {
            return quotePhrase(this.encodedPersonal) + " <" + str2 + ">";
        }
        if (isGroup() || isSimple()) {
            return str2;
        }
        return "<" + str2 + ">";
    }

    public String toUnicodeString() {
        String personal = getPersonal();
        if (personal != null) {
            return quotePhrase(personal) + " <" + this.address + ">";
        }
        if (isGroup() || isSimple()) {
            return this.address;
        }
        return "<" + this.address + ">";
    }

    private static String quotePhrase(String str) {
        int length = str.length();
        boolean z = false;
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '\"' || cCharAt == '\\') {
                StringBuilder sb = new StringBuilder(length + 3);
                sb.append('\"');
                for (int i2 = 0; i2 < length; i2++) {
                    char cCharAt2 = str.charAt(i2);
                    if (cCharAt2 == '\"' || cCharAt2 == '\\') {
                        sb.append('\\');
                    }
                    sb.append(cCharAt2);
                }
                sb.append('\"');
                return sb.toString();
            }
            if ((cCharAt < ' ' && cCharAt != '\r' && cCharAt != '\n' && cCharAt != '\t') || ((cCharAt >= 127 && !allowUtf8) || rfc822phrase.indexOf(cCharAt) >= 0)) {
                z = true;
            }
        }
        if (!z) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder(length + 2);
        sb2.append('\"');
        sb2.append(str);
        sb2.append('\"');
        return sb2.toString();
    }

    private static String unquote(String str) {
        if (!str.startsWith("\"") || !str.endsWith("\"") || str.length() <= 1) {
            return str;
        }
        String strSubstring = str.substring(1, str.length() - 1);
        if (strSubstring.indexOf(92) < 0) {
            return strSubstring;
        }
        StringBuilder sb = new StringBuilder(strSubstring.length());
        int i = 0;
        while (i < strSubstring.length()) {
            char cCharAt = strSubstring.charAt(i);
            if (cCharAt == '\\' && i < strSubstring.length() - 1) {
                i++;
                cCharAt = strSubstring.charAt(i);
            }
            sb.append(cCharAt);
            i++;
        }
        return sb.toString();
    }

    @Override // javax.mail.Address
    public boolean equals(Object obj) {
        if (!(obj instanceof InternetAddress)) {
            return false;
        }
        String address = ((InternetAddress) obj).getAddress();
        String str = this.address;
        if (address == str) {
            return true;
        }
        return str != null && str.equalsIgnoreCase(address);
    }

    public int hashCode() {
        String str = this.address;
        if (str == null) {
            return 0;
        }
        return str.toLowerCase(Locale.ENGLISH).hashCode();
    }

    public static String toString(Address[] addressArr) {
        return toString(addressArr, 0);
    }

    public static String toUnicodeString(Address[] addressArr) {
        return toUnicodeString(addressArr, 0);
    }

    public static String toString(Address[] addressArr, int i) {
        if (addressArr == null || addressArr.length == 0) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < addressArr.length; i2++) {
            if (i2 != 0) {
                sb.append(", ");
                i += 2;
            }
            String strFold = MimeUtility.fold(0, addressArr[i2].toString());
            if (lengthOfFirstSegment(strFold) + i > 76) {
                int length = sb.length();
                if (length > 0) {
                    int i3 = length - 1;
                    if (sb.charAt(i3) == ' ') {
                        sb.setLength(i3);
                    }
                }
                sb.append("\r\n\t");
                i = 8;
            }
            sb.append(strFold);
            i = lengthOfLastSegment(strFold, i);
        }
        return sb.toString();
    }

    public static String toUnicodeString(Address[] addressArr, int i) {
        if (addressArr == null || addressArr.length == 0) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        for (int i2 = 0; i2 < addressArr.length; i2++) {
            if (i2 != 0) {
                sb.append(", ");
                i += 2;
            }
            String unicodeString = ((InternetAddress) addressArr[i2]).toUnicodeString();
            if (MimeUtility.checkAscii(unicodeString) != 1) {
                unicodeString = new String(unicodeString.getBytes(StandardCharsets.UTF_8), StandardCharsets.ISO_8859_1);
                z = true;
            }
            String strFold = MimeUtility.fold(0, unicodeString);
            if (lengthOfFirstSegment(strFold) + i > 76) {
                int length = sb.length();
                if (length > 0) {
                    int i3 = length - 1;
                    if (sb.charAt(i3) == ' ') {
                        sb.setLength(i3);
                    }
                }
                sb.append("\r\n\t");
                i = 8;
            }
            sb.append(strFold);
            i = lengthOfLastSegment(strFold, i);
        }
        String string = sb.toString();
        return z ? new String(string.getBytes(StandardCharsets.ISO_8859_1), StandardCharsets.UTF_8) : string;
    }

    private static int lengthOfFirstSegment(String str) {
        int iIndexOf = str.indexOf("\r\n");
        return iIndexOf != -1 ? iIndexOf : str.length();
    }

    private static int lengthOfLastSegment(String str, int i) {
        int iLastIndexOf = str.lastIndexOf("\r\n");
        if (iLastIndexOf != -1) {
            return (str.length() - iLastIndexOf) - 2;
        }
        return str.length() + i;
    }

    public static InternetAddress getLocalAddress(Session session) {
        try {
            return _getLocalAddress(session);
        } catch (SecurityException | UnknownHostException | AddressException unused) {
            return null;
        }
    }

    static InternetAddress _getLocalAddress(Session session) throws AddressException, SecurityException, UnknownHostException {
        String property;
        String property2;
        String localHostName;
        if (session == null) {
            property2 = System.getProperty("user.name");
            localHostName = getLocalHostName();
            property = null;
        } else {
            property = session.getProperty("mail.from");
            if (property == null) {
                String property3 = session.getProperty("mail.user");
                if (property3 == null || property3.length() == 0) {
                    property3 = session.getProperty("user.name");
                }
                String property4 = (property3 == null || property3.length() == 0) ? System.getProperty("user.name") : property3;
                String property5 = session.getProperty("mail.host");
                if (property5 == null || property5.length() == 0) {
                    property5 = getLocalHostName();
                }
                String str = property4;
                localHostName = property5;
                property2 = str;
            } else {
                property2 = null;
                localHostName = null;
            }
        }
        if (property == null && property2 != null && property2.length() != 0 && localHostName != null && localHostName.length() != 0) {
            property = MimeUtility.quote(property2.trim(), "()<>,;:\\\"[]@\t ") + "@" + localHostName;
        }
        if (property == null) {
            return null;
        }
        return new InternetAddress(property);
    }

    private static String getLocalHostName() throws UnknownHostException {
        InetAddress localHost = InetAddress.getLocalHost();
        String canonicalHostName = null;
        if (localHost != null) {
            canonicalHostName = useCanonicalHostName ? localHost.getCanonicalHostName() : null;
            if (canonicalHostName == null) {
                canonicalHostName = localHost.getHostName();
            }
            if (canonicalHostName == null) {
                canonicalHostName = localHost.getHostAddress();
            }
            if (canonicalHostName != null && canonicalHostName.length() > 0 && isInetAddressLiteral(canonicalHostName)) {
                return "[" + canonicalHostName + AbstractJsonLexerKt.END_LIST;
            }
        }
        return canonicalHostName;
    }

    private static boolean isInetAddressLiteral(String str) {
        boolean z = false;
        boolean z2 = false;
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if ((cCharAt < '0' || cCharAt > '9') && cCharAt != '.') {
                if ((cCharAt >= 'a' && cCharAt <= 'z') || (cCharAt >= 'A' && cCharAt <= 'Z')) {
                    z = true;
                } else {
                    if (cCharAt != ':') {
                        return false;
                    }
                    z2 = true;
                }
            }
        }
        return !z || z2;
    }

    public static InternetAddress[] parse(String str) throws AddressException {
        return parse(str, true);
    }

    public static InternetAddress[] parse(String str, boolean z) throws AddressException {
        return parse(str, z, false);
    }

    public static InternetAddress[] parseHeader(String str, boolean z) throws AddressException {
        return parse(MimeUtility.unfold(str), z, true);
    }

    /* JADX WARN: Code duplicated, block: B:139:0x019c  */
    /* JADX WARN: Code duplicated, block: B:141:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:154:0x01d7  */
    /* JADX WARN: Code duplicated, block: B:202:0x024f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:209:0x0260  */
    /* JADX WARN: Code duplicated, block: B:214:0x026e A[PHI: r2
  0x026e: PHI (r2v23 int) = (r2v16 int), (r2v54 int) binds: [B:213:0x026c, B:36:0x005b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:216:0x0274 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:217:0x0276  */
    /* JADX WARN: Code duplicated, block: B:218:0x0279 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:219:0x027b  */
    /* JADX WARN: Code duplicated, block: B:225:0x029e  */
    /* JADX WARN: Code duplicated, block: B:244:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:246:0x02ea  */
    /* JADX WARN: Code duplicated, block: B:249:0x02f7  */
    /* JADX WARN: Code duplicated, block: B:265:0x031d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:269:0x0326 A[PHI: r2 r8 r9 r13
  0x0326: PHI (r2v15 int) = (r2v11 int), (r2v27 int), (r2v34 int) binds: [B:264:0x031b, B:201:0x024d, B:187:0x022c] A[DONT_GENERATE, DONT_INLINE]
  0x0326: PHI (r8v5 int) = (r8v3 int), (r8v14 int), (r8v1 int) binds: [B:264:0x031b, B:201:0x024d, B:187:0x022c] A[DONT_GENERATE, DONT_INLINE]
  0x0326: PHI (r9v3 int) = (r9v1 int), (r9v1 int), (r9v11 int) binds: [B:264:0x031b, B:201:0x024d, B:187:0x022c] A[DONT_GENERATE, DONT_INLINE]
  0x0326: PHI (r13v3 int) = (r13v1 int), (r13v1 int), (r13v6 int) binds: [B:264:0x031b, B:201:0x024d, B:187:0x022c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:282:0x0356  */
    /* JADX WARN: Code duplicated, block: B:318:0x0253 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:320:0x0320 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0096  */
    private static InternetAddress[] parse(String str, boolean z, boolean z2) throws AddressException {
        String strUnquote;
        int i;
        int i2;
        String strTrim;
        String strUnquote2;
        InternetAddress internetAddress;
        int i3;
        int i4;
        boolean z3;
        int i5;
        int i6;
        int length = str.length();
        boolean z4 = z2 && !z;
        ArrayList arrayList = new ArrayList();
        int i7 = 0;
        int i8 = -1;
        int i9 = -1;
        boolean z5 = false;
        boolean z6 = false;
        boolean z7 = false;
        int i10 = -1;
        int i11 = -1;
        while (i7 < length) {
            char cCharAt = str.charAt(i7);
            if (cCharAt != '\t' && cCharAt != '\n' && cCharAt != '\r' && cCharAt != ' ') {
                if (cCharAt == '\"') {
                    if (i8 == -1) {
                        i8 = i7;
                    }
                    i7++;
                    i = i7;
                    while (i < length) {
                        char cCharAt2 = str.charAt(i);
                        if (cCharAt2 != '\"') {
                            if (cCharAt2 == '\\') {
                                i++;
                            }
                            i++;
                        } else {
                            if (i >= length) {
                                i7 = i;
                            } else if (!z4) {
                                throw new AddressException("Missing '\"'", str, i);
                            }
                            z7 = true;
                        }
                    }
                    if (i >= length) {
                        i7 = i;
                    } else if (!z4) {
                        throw new AddressException("Missing '\"'", str, i);
                    }
                    z7 = true;
                } else if (cCharAt == ',') {
                    i2 = -1;
                    if (i8 == -1) {
                        i8 = i2;
                        i9 = i8;
                        z6 = false;
                        z7 = false;
                    } else if (z5) {
                        z6 = false;
                    } else {
                        if (i9 == -1) {
                            i9 = i7;
                        }
                        strTrim = str.substring(i8, i9).trim();
                        if (z7 || i10 < 0) {
                            strUnquote2 = null;
                        } else {
                            strUnquote2 = unquote(str.substring(i10, i11).trim());
                            if (strUnquote2.trim().length() == 0) {
                                strUnquote2 = null;
                            }
                        }
                        if (z2 && !z && strUnquote2 != null && strUnquote2.indexOf(64) >= 0 && strTrim.indexOf(64) < 0 && strTrim.indexOf(33) < 0) {
                            String str2 = strUnquote2;
                            strUnquote2 = strTrim;
                            strTrim = str2;
                        }
                        if (!z7 || z || z2) {
                            if (!z4) {
                                checkAddress(strTrim, z6, false);
                            }
                            internetAddress = new InternetAddress();
                            internetAddress.setAddress(strTrim);
                            if (strUnquote2 != null) {
                                internetAddress.encodedPersonal = strUnquote2;
                            }
                            arrayList.add(internetAddress);
                        } else {
                            StringTokenizer stringTokenizer = new StringTokenizer(strTrim);
                            while (stringTokenizer.hasMoreTokens()) {
                                String strNextToken = stringTokenizer.nextToken();
                                checkAddress(strNextToken, false, false);
                                InternetAddress internetAddress2 = new InternetAddress();
                                internetAddress2.setAddress(strNextToken);
                                arrayList.add(internetAddress2);
                            }
                        }
                        i8 = -1;
                        i9 = -1;
                        z6 = false;
                        z7 = false;
                        i10 = -1;
                        i11 = -1;
                    }
                } else if (cCharAt == '>') {
                    if (!z4) {
                        throw new AddressException("Missing '<'", str, i7);
                    }
                    if (i8 == -1) {
                        i8 = i7;
                    }
                } else if (cCharAt != '[') {
                    char c = '(';
                    if (cCharAt == '(') {
                        if (i8 >= 0 && i9 == -1) {
                            i9 = i7;
                        }
                        i7++;
                        int i12 = i7;
                        int i13 = 1;
                        while (i12 < length && i13 > 0) {
                            char cCharAt3 = str.charAt(i12);
                            if (cCharAt3 == c) {
                                i13++;
                            } else if (cCharAt3 == ')') {
                                i13--;
                            } else if (cCharAt3 == '\\') {
                                i12++;
                            }
                            i12++;
                            c = '(';
                        }
                        if (i13 <= 0) {
                            i = i12 - 1;
                            if (i10 == -1) {
                                i10 = i7;
                            }
                            if (i11 == -1) {
                                i7 = i;
                                i11 = i7;
                            } else {
                                i7 = i;
                            }
                        } else if (!z4) {
                            throw new AddressException("Missing ')'", str, i12);
                        }
                    } else if (cCharAt != ')') {
                        switch (cCharAt) {
                            case ':':
                                if (z5 && !z4) {
                                    throw new AddressException("Nested group", str, i7);
                                }
                                if (i8 == -1) {
                                    i8 = i7;
                                }
                                if (!z2 || z) {
                                    z5 = true;
                                    z7 = true;
                                } else {
                                    int i14 = i7 + 1;
                                    if (i14 < length) {
                                        char cCharAt4 = str.charAt(i14);
                                        if (")>[]:@\\,.".indexOf(cCharAt4) < 0) {
                                            String strSubstring = str.substring(i8, i7);
                                            if (!ignoreBogusGroupName && (strSubstring.equalsIgnoreCase("mailto") || strSubstring.equalsIgnoreCase(HttpHeaders.FROM) || strSubstring.equalsIgnoreCase("To") || strSubstring.equalsIgnoreCase("Cc") || strSubstring.equalsIgnoreCase("Subject") || strSubstring.equalsIgnoreCase("Re"))) {
                                                i8 = -1;
                                            } else {
                                                z5 = true;
                                            }
                                        } else if (cCharAt4 == '@') {
                                            for (int i15 = i7 + 2; i15 < length && (cCharAt4 = str.charAt(i15)) != ';' && ")>[]:@\\,.".indexOf(cCharAt4) < 0; i15++) {
                                            }
                                            if (cCharAt4 != ';') {
                                                String strSubstring2 = str.substring(i8, i7);
                                                if (!ignoreBogusGroupName) {
                                                    z5 = true;
                                                } else {
                                                    z5 = true;
                                                }
                                            }
                                        }
                                    } else {
                                        String strSubstring3 = str.substring(i8, i7);
                                        if (!ignoreBogusGroupName) {
                                            z5 = true;
                                        } else {
                                            z5 = true;
                                        }
                                    }
                                }
                                break;
                                break;
                            case ';':
                                if (i8 == -1) {
                                    i8 = -1;
                                    i9 = -1;
                                    z6 = false;
                                    z7 = false;
                                } else if (!z5) {
                                    if (!z4) {
                                        throw new AddressException("Illegal semicolon, not in group", str, i7);
                                    }
                                    i2 = -1;
                                    if (i8 == -1) {
                                        i8 = i2;
                                        i9 = i8;
                                        z6 = false;
                                        z7 = false;
                                    } else if (z5) {
                                        z6 = false;
                                    } else {
                                        if (i9 == -1) {
                                            i9 = i7;
                                        }
                                        strTrim = str.substring(i8, i9).trim();
                                        if (z7) {
                                            strUnquote2 = null;
                                        } else {
                                            strUnquote2 = null;
                                        }
                                        if (z2) {
                                            String str3 = strUnquote2;
                                            strUnquote2 = strTrim;
                                            strTrim = str3;
                                        }
                                        if (!z7) {
                                            if (!z4) {
                                                checkAddress(strTrim, z6, false);
                                            }
                                            internetAddress = new InternetAddress();
                                            internetAddress.setAddress(strTrim);
                                            if (strUnquote2 != null) {
                                                internetAddress.encodedPersonal = strUnquote2;
                                            }
                                            arrayList.add(internetAddress);
                                        } else {
                                            if (!z4) {
                                                checkAddress(strTrim, z6, false);
                                            }
                                            internetAddress = new InternetAddress();
                                            internetAddress.setAddress(strTrim);
                                            if (strUnquote2 != null) {
                                                internetAddress.encodedPersonal = strUnquote2;
                                            }
                                            arrayList.add(internetAddress);
                                        }
                                        i8 = -1;
                                        i9 = -1;
                                        z6 = false;
                                        z7 = false;
                                        i10 = -1;
                                        i11 = -1;
                                    }
                                } else if (!z2 || z || (i3 = i7 + 1) >= length || str.charAt(i3) != '@') {
                                    InternetAddress internetAddress3 = new InternetAddress();
                                    internetAddress3.setAddress(str.substring(i8, i7 + 1).trim());
                                    arrayList.add(internetAddress3);
                                    i8 = -1;
                                    i9 = -1;
                                    z5 = false;
                                    z6 = false;
                                    z7 = false;
                                    i10 = -1;
                                    i11 = -1;
                                } else {
                                    z5 = false;
                                }
                                break;
                            case '<':
                                i2 = -1;
                                if (z6) {
                                    if (!z4) {
                                        throw new AddressException("Extra route-addr", str, i7);
                                    }
                                    if (i8 != -1) {
                                        if (z5) {
                                            z7 = true;
                                        } else {
                                            if (i9 == -1) {
                                                i9 = i7;
                                            }
                                            String strTrim2 = str.substring(i8, i9).trim();
                                            InternetAddress internetAddress4 = new InternetAddress();
                                            internetAddress4.setAddress(strTrim2);
                                            if (i10 >= 0) {
                                                internetAddress4.encodedPersonal = unquote(str.substring(i10, i11).trim());
                                            }
                                            arrayList.add(internetAddress4);
                                            i8 = -1;
                                            i9 = -1;
                                            z6 = false;
                                            z7 = false;
                                            i10 = -1;
                                            i11 = -1;
                                        }
                                    }
                                    i8 = i2;
                                    i9 = i8;
                                    z6 = false;
                                    z7 = false;
                                } else {
                                    z7 = true;
                                }
                                int i16 = i7 + 1;
                                int i17 = i16;
                                boolean z8 = false;
                                while (true) {
                                    i4 = i16;
                                    if (i17 < length) {
                                        char cCharAt5 = str.charAt(i17);
                                        z3 = z8;
                                        if (cCharAt5 != '\"') {
                                            if (cCharAt5 != '>') {
                                                if (cCharAt5 == '\\') {
                                                    i17++;
                                                }
                                            } else if (!z3) {
                                            }
                                            z8 = z3;
                                        } else {
                                            z8 = !z3;
                                        }
                                        i17++;
                                        i16 = i4;
                                    } else {
                                        z3 = z8;
                                    }
                                }
                                if (!z3) {
                                    i5 = i17;
                                } else {
                                    if (!z4) {
                                        throw new AddressException("Missing '\"'", str, i17);
                                    }
                                    i5 = i4;
                                    while (i5 < length) {
                                        char cCharAt6 = str.charAt(i5);
                                        if (cCharAt6 == '\\') {
                                            i5++;
                                        } else if (cCharAt6 == '>') {
                                        }
                                        i5++;
                                    }
                                }
                                if (i5 >= length) {
                                    if (!z4) {
                                        throw new AddressException("Missing '>'", str, i5);
                                    }
                                    if (i8 == -1) {
                                        i8 = i7;
                                    }
                                    i7 = i4;
                                } else {
                                    if (z5) {
                                        i6 = i8;
                                    } else {
                                        if (i8 < 0) {
                                            i8 = i10;
                                            i7 = i11;
                                        }
                                        i11 = i7;
                                        i10 = i8;
                                        i6 = i4;
                                    }
                                    i9 = i5;
                                    i8 = i6;
                                    z6 = true;
                                    i7 = i9;
                                }
                                break;
                            default:
                                if (i8 == -1) {
                                    i8 = i7;
                                }
                                break;
                        }
                    } else {
                        if (!z4) {
                            throw new AddressException("Missing '('", str, i7);
                        }
                        if (i8 == -1) {
                            i8 = i7;
                        }
                    }
                    z7 = true;
                } else {
                    if (i8 == -1) {
                        i8 = i7;
                    }
                    i7++;
                    i = i7;
                    while (i < length) {
                        char cCharAt7 = str.charAt(i);
                        if (cCharAt7 == '\\') {
                            i++;
                        } else if (cCharAt7 == ']') {
                            if (i >= length) {
                                i7 = i;
                            } else if (!z4) {
                                throw new AddressException("Missing ']'", str, i);
                            }
                            z7 = true;
                        }
                        i++;
                    }
                    if (i >= length) {
                        i7 = i;
                    } else if (!z4) {
                        throw new AddressException("Missing ']'", str, i);
                    }
                    z7 = true;
                }
            }
            i7++;
        }
        if (i8 >= 0) {
            if (i9 != -1) {
                length = i9;
            }
            String strTrim3 = str.substring(i8, length).trim();
            if (!z7 || i10 < 0) {
                strUnquote = null;
            } else {
                strUnquote = unquote(str.substring(i10, i11).trim());
                if (strUnquote.trim().length() == 0) {
                    strUnquote = null;
                }
            }
            if (z2 && !z && strUnquote != null && strUnquote.indexOf(64) >= 0 && strTrim3.indexOf(64) < 0 && strTrim3.indexOf(33) < 0) {
                strTrim3 = strUnquote;
                strUnquote = strTrim3;
            }
            if (z7 || z || z2) {
                if (!z4) {
                    checkAddress(strTrim3, z6, false);
                }
                InternetAddress internetAddress5 = new InternetAddress();
                internetAddress5.setAddress(strTrim3);
                if (strUnquote != null) {
                    internetAddress5.encodedPersonal = strUnquote;
                }
                arrayList.add(internetAddress5);
            } else {
                StringTokenizer stringTokenizer2 = new StringTokenizer(strTrim3);
                while (stringTokenizer2.hasMoreTokens()) {
                    String strNextToken2 = stringTokenizer2.nextToken();
                    checkAddress(strNextToken2, false, false);
                    InternetAddress internetAddress6 = new InternetAddress();
                    internetAddress6.setAddress(strNextToken2);
                    arrayList.add(internetAddress6);
                }
            }
        }
        InternetAddress[] internetAddressArr = new InternetAddress[arrayList.size()];
        arrayList.toArray(internetAddressArr);
        return internetAddressArr;
    }

    public void validate() throws AddressException {
        if (isGroup()) {
            getGroup(true);
        } else {
            checkAddress(getAddress(), true, true);
        }
    }

    private static void checkAddress(String str, boolean z, boolean z2) throws AddressException {
        int i;
        int i2;
        if (str == null) {
            throw new AddressException("Address is null");
        }
        int length = str.length();
        if (length == 0) {
            throw new AddressException("Empty address", str);
        }
        if (z && str.charAt(0) == '@') {
            i = 0;
            while (true) {
                int iIndexOfAny = indexOfAny(str, ",:", i);
                if (iIndexOfAny < 0) {
                    break;
                }
                if (str.charAt(i) != '@') {
                    throw new AddressException("Illegal route-addr", str);
                }
                if (str.charAt(iIndexOfAny) == ':') {
                    i = iIndexOfAny + 1;
                    break;
                }
                i = iIndexOfAny + 1;
            }
        } else {
            i = 0;
        }
        char c = 65535;
        boolean z3 = false;
        int i3 = i;
        char c2 = 65535;
        while (i3 < length) {
            char cCharAt = str.charAt(i3);
            if (cCharAt != '\\' && c != '\\') {
                if (cCharAt != '\"') {
                    if (cCharAt == '\r') {
                        int i4 = i3 + 1;
                        if (i4 < length && str.charAt(i4) != '\n') {
                            throw new AddressException("Quoted local address contains CR without LF", str);
                        }
                    } else if (cCharAt == '\n') {
                        int i5 = i3 + 1;
                        if (i5 < length && str.charAt(i5) != ' ' && str.charAt(i5) != '\t') {
                            throw new AddressException("Quoted local address contains newline without whitespace", str);
                        }
                    } else if (cCharAt == '.') {
                        if (i3 == i) {
                            throw new AddressException("Local address starts with dot", str);
                        }
                        if (c == '.') {
                            throw new AddressException("Local address contains dot-dot", str);
                        }
                    }
                    if (z3) {
                        continue;
                    } else {
                        if (cCharAt == '@') {
                            if (i3 == 0) {
                                throw new AddressException("Missing local name", str);
                            }
                            if (c == '.') {
                                throw new AddressException("Local address ends with dot", str);
                            }
                            c2 = c;
                            c = cCharAt;
                            break;
                        }
                        if (cCharAt <= ' ' || cCharAt == 127) {
                            throw new AddressException("Local address contains control or whitespace", str);
                        }
                        if (specialsNoDot.indexOf(cCharAt) >= 0) {
                            throw new AddressException("Local address contains illegal character", str);
                        }
                    }
                } else if (z3) {
                    if (z2 && (i2 = i3 + 1) < length && str.charAt(i2) != '@') {
                        throw new AddressException("Quote not at end of local address", str);
                    }
                    z3 = false;
                } else {
                    if (z2 && i3 != 0) {
                        throw new AddressException("Quote not at start of local address", str);
                    }
                    z3 = true;
                }
            }
            i3++;
            c2 = c;
            c = cCharAt;
        }
        if (z3) {
            throw new AddressException("Unterminated quote", str);
        }
        if (c != '@') {
            if (z2) {
                throw new AddressException("Missing final '@domain'", str);
            }
            return;
        }
        int i6 = i3 + 1;
        if (i6 >= length) {
            throw new AddressException("Missing domain", str);
        }
        if (str.charAt(i6) == '.') {
            throw new AddressException("Domain starts with dot", str);
        }
        boolean z4 = false;
        int i7 = i6;
        while (i7 < length) {
            char cCharAt2 = str.charAt(i7);
            if (cCharAt2 == '[') {
                if (i7 != i6) {
                    throw new AddressException("Domain literal not at start of domain", str);
                }
                z4 = true;
            } else if (cCharAt2 == ']') {
                if (i7 != length - 1) {
                    throw new AddressException("Domain literal end not at end of domain", str);
                }
                z4 = false;
            } else {
                if (cCharAt2 <= ' ' || cCharAt2 == 127) {
                    throw new AddressException("Domain contains control or whitespace", str);
                }
                if (z4) {
                    continue;
                } else {
                    if (!Character.isLetterOrDigit(cCharAt2) && cCharAt2 != '-' && cCharAt2 != '.') {
                        throw new AddressException("Domain contains illegal character", str);
                    }
                    if (cCharAt2 == '.' && c2 == '.') {
                        throw new AddressException("Domain contains dot-dot", str);
                    }
                }
            }
            i7++;
            c2 = cCharAt2;
        }
        if (c2 == '.') {
            throw new AddressException("Domain ends with dot", str);
        }
    }

    private boolean isSimple() {
        String str = this.address;
        return str == null || indexOfAny(str, specialsNoDotNoAt) < 0;
    }

    public boolean isGroup() {
        String str = this.address;
        return str != null && str.endsWith(";") && this.address.indexOf(58) > 0;
    }

    public InternetAddress[] getGroup(boolean z) throws AddressException {
        int iIndexOf;
        String address = getAddress();
        if (address != null && address.endsWith(";") && (iIndexOf = address.indexOf(58)) >= 0) {
            return parseHeader(address.substring(iIndexOf + 1, address.length() - 1), z);
        }
        return null;
    }

    private static int indexOfAny(String str, String str2) {
        return indexOfAny(str, str2, 0);
    }

    private static int indexOfAny(String str, String str2, int i) {
        try {
            int length = str.length();
            while (i < length) {
                if (str2.indexOf(str.charAt(i)) >= 0) {
                    return i;
                }
                i++;
            }
        } catch (StringIndexOutOfBoundsException unused) {
        }
        return -1;
    }
}
