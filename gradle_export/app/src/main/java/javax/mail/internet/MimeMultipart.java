package javax.mail.internet;

import androidx.core.view.PointerIconCompat;
import com.sun.mail.util.ASCIIUtility;
import com.sun.mail.util.LineInputStream;
import com.sun.mail.util.LineOutputStream;
import com.sun.mail.util.PropUtil;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import javax.activation.DataSource;
import javax.mail.BodyPart;
import javax.mail.MessageAware;
import javax.mail.MessagingException;
import javax.mail.Multipart;
import javax.mail.MultipartDataSource;

/* JADX INFO: loaded from: classes5.dex */
public class MimeMultipart extends Multipart {
    protected boolean allowEmpty;
    protected boolean complete;
    protected DataSource ds;
    protected boolean ignoreExistingBoundaryParameter;
    protected boolean ignoreMissingBoundaryParameter;
    protected boolean ignoreMissingEndBoundary;
    protected boolean parsed;
    protected String preamble;

    public MimeMultipart() {
        this("mixed");
    }

    public MimeMultipart(String str) {
        this.ds = null;
        this.parsed = true;
        this.complete = true;
        this.preamble = null;
        this.ignoreMissingEndBoundary = true;
        this.ignoreMissingBoundaryParameter = true;
        this.ignoreExistingBoundaryParameter = false;
        this.allowEmpty = false;
        String uniqueBoundaryValue = UniqueValue.getUniqueBoundaryValue();
        ContentType contentType = new ContentType("multipart", str, null);
        contentType.setParameter("boundary", uniqueBoundaryValue);
        this.contentType = contentType.toString();
        initializeProperties();
    }

    public MimeMultipart(BodyPart... bodyPartArr) throws MessagingException {
        this();
        for (BodyPart bodyPart : bodyPartArr) {
            super.addBodyPart(bodyPart);
        }
    }

    public MimeMultipart(String str, BodyPart... bodyPartArr) throws MessagingException {
        this(str);
        for (BodyPart bodyPart : bodyPartArr) {
            super.addBodyPart(bodyPart);
        }
    }

    public MimeMultipart(DataSource dataSource) throws MessagingException {
        this.ds = null;
        this.parsed = true;
        this.complete = true;
        this.preamble = null;
        this.ignoreMissingEndBoundary = true;
        this.ignoreMissingBoundaryParameter = true;
        this.ignoreExistingBoundaryParameter = false;
        this.allowEmpty = false;
        if (dataSource instanceof MessageAware) {
            setParent(((MessageAware) dataSource).getMessageContext().getPart());
        }
        if (dataSource instanceof MultipartDataSource) {
            setMultipartDataSource((MultipartDataSource) dataSource);
            return;
        }
        this.parsed = false;
        this.ds = dataSource;
        this.contentType = dataSource.getContentType();
    }

    protected void initializeProperties() {
        this.ignoreMissingEndBoundary = PropUtil.getBooleanSystemProperty("mail.mime.multipart.ignoremissingendboundary", true);
        this.ignoreMissingBoundaryParameter = PropUtil.getBooleanSystemProperty("mail.mime.multipart.ignoremissingboundaryparameter", true);
        this.ignoreExistingBoundaryParameter = PropUtil.getBooleanSystemProperty("mail.mime.multipart.ignoreexistingboundaryparameter", false);
        this.allowEmpty = PropUtil.getBooleanSystemProperty("mail.mime.multipart.allowempty", false);
    }

    public synchronized void setSubType(String str) throws MessagingException {
        ContentType contentType = new ContentType(this.contentType);
        contentType.setSubType(str);
        this.contentType = contentType.toString();
    }

    @Override // javax.mail.Multipart
    public synchronized int getCount() throws MessagingException {
        parse();
        return super.getCount();
    }

    @Override // javax.mail.Multipart
    public synchronized BodyPart getBodyPart(int i) throws MessagingException {
        parse();
        return super.getBodyPart(i);
    }

    public synchronized BodyPart getBodyPart(String str) throws MessagingException {
        parse();
        int count = getCount();
        for (int i = 0; i < count; i++) {
            MimeBodyPart mimeBodyPart = (MimeBodyPart) getBodyPart(i);
            String contentID = mimeBodyPart.getContentID();
            if (contentID != null && contentID.equals(str)) {
                return mimeBodyPart;
            }
        }
        return null;
    }

    @Override // javax.mail.Multipart
    public boolean removeBodyPart(BodyPart bodyPart) throws MessagingException {
        parse();
        return super.removeBodyPart(bodyPart);
    }

    @Override // javax.mail.Multipart
    public void removeBodyPart(int i) throws MessagingException {
        parse();
        super.removeBodyPart(i);
    }

    @Override // javax.mail.Multipart
    public synchronized void addBodyPart(BodyPart bodyPart) throws MessagingException {
        parse();
        super.addBodyPart(bodyPart);
    }

    @Override // javax.mail.Multipart
    public synchronized void addBodyPart(BodyPart bodyPart, int i) throws MessagingException {
        parse();
        super.addBodyPart(bodyPart, i);
    }

    public synchronized boolean isComplete() throws MessagingException {
        parse();
        return this.complete;
    }

    public synchronized String getPreamble() throws MessagingException {
        parse();
        return this.preamble;
    }

    public synchronized void setPreamble(String str) throws MessagingException {
        this.preamble = str;
    }

    protected synchronized void updateHeaders() throws MessagingException {
        parse();
        for (int i = 0; i < this.parts.size(); i++) {
            ((MimeBodyPart) this.parts.elementAt(i)).updateHeaders();
        }
    }

    @Override // javax.mail.Multipart
    public synchronized void writeTo(OutputStream outputStream) throws MessagingException, IOException {
        parse();
        String str = "--" + new ContentType(this.contentType).getParameter("boundary");
        LineOutputStream lineOutputStream = new LineOutputStream(outputStream);
        String str2 = this.preamble;
        if (str2 != null) {
            byte[] bytes = ASCIIUtility.getBytes(str2);
            lineOutputStream.write(bytes);
            if (bytes.length > 0 && bytes[bytes.length - 1] != 13 && bytes[bytes.length - 1] != 10) {
                lineOutputStream.writeln();
            }
        }
        if (this.parts.size() == 0) {
            if (this.allowEmpty) {
                lineOutputStream.writeln(str);
                lineOutputStream.writeln();
            } else {
                throw new MessagingException("Empty multipart: " + this.contentType);
            }
        } else {
            for (int i = 0; i < this.parts.size(); i++) {
                lineOutputStream.writeln(str);
                ((MimeBodyPart) this.parts.elementAt(i)).writeTo(outputStream);
                lineOutputStream.writeln();
            }
        }
        lineOutputStream.writeln(str + "--");
    }

    /* JADX WARN: Code duplicated, block: B:241:0x00d8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:247:0x006a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x00da A[Catch: all -> 0x0338, IOException -> 0x033a, TryCatch #5 {all -> 0x0338, blocks: (B:35:0x0064, B:36:0x006a, B:38:0x0077, B:40:0x007e, B:44:0x0087, B:45:0x008a, B:47:0x0092, B:50:0x0099, B:52:0x00a4, B:54:0x00aa, B:67:0x00d2, B:70:0x00da, B:71:0x00e4, B:57:0x00b4, B:59:0x00ba, B:61:0x00c2, B:63:0x00c9, B:73:0x00f2, B:75:0x00fa, B:80:0x0103, B:81:0x010a, B:82:0x010b, B:84:0x0117, B:85:0x0120, B:87:0x0125, B:89:0x0129, B:91:0x0131, B:94:0x0141, B:93:0x013c, B:95:0x0146, B:98:0x0153, B:99:0x0157, B:101:0x015d, B:105:0x0166, B:107:0x016a, B:108:0x016e, B:109:0x0175, B:112:0x017f, B:115:0x0187, B:117:0x0195, B:118:0x019c, B:120:0x01aa, B:123:0x01b0, B:124:0x01b4, B:176:0x025c, B:186:0x028b, B:177:0x0267, B:179:0x026a, B:181:0x0277, B:184:0x027d, B:185:0x0281, B:125:0x01c1, B:126:0x01c8, B:129:0x01cc, B:137:0x01ea, B:143:0x01f7, B:190:0x02c1, B:195:0x02d8, B:196:0x02de, B:198:0x02ea, B:199:0x02f9, B:203:0x0307, B:205:0x030d, B:153:0x0211, B:154:0x021b, B:156:0x0223, B:158:0x022b, B:171:0x0249, B:173:0x0255, B:188:0x02a2, B:132:0x01d7, B:116:0x018f, B:207:0x0328, B:208:0x032f, B:111:0x0179, B:217:0x033b, B:218:0x0342), top: B:231:0x0064, outer: #0, inners: #1 }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v12 */
    /* JADX WARN: Type inference failed for: r10v2, types: [int] */
    /* JADX WARN: Type inference failed for: r11v22 */
    /* JADX WARN: Type inference failed for: r11v32 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v8, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r11v9, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r21v11 */
    /* JADX WARN: Type inference failed for: r21v12 */
    /* JADX WARN: Type inference failed for: r21v14 */
    /* JADX WARN: Type inference failed for: r21v15 */
    /* JADX WARN: Type inference failed for: r21v18 */
    /* JADX WARN: Type inference failed for: r21v19 */
    /* JADX WARN: Type inference failed for: r21v2 */
    /* JADX WARN: Type inference failed for: r21v20 */
    /* JADX WARN: Type inference failed for: r21v21 */
    /* JADX WARN: Type inference failed for: r21v22 */
    /* JADX WARN: Type inference failed for: r21v3 */
    /* JADX WARN: Type inference failed for: r4v15 */
    /* JADX WARN: Type inference failed for: r4v25 */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Type inference failed for: r4v9, types: [java.io.ByteArrayOutputStream] */
    protected synchronized void parse() throws MessagingException {
        String line;
        boolean z;
        InternetHeaders internetHeadersCreateInternetHeaders;
        ByteArrayOutputStream byteArrayOutputStream;
        byte[] bArr;
        int fully;
        int i;
        LineInputStream lineInputStream;
        long j;
        int i2;
        ?? r21;
        ?? r11;
        MimeBodyPart mimeBodyPartCreateMimeBodyPart;
        ?? r4;
        SharedInputStream sharedInputStream;
        InternetHeaders internetHeaders;
        int i3;
        byte b;
        String line2;
        String parameter;
        if (this.parsed) {
            return;
        }
        initializeProperties();
        try {
            InputStream inputStream = this.ds.getInputStream();
            if (!(inputStream instanceof ByteArrayInputStream) && !(inputStream instanceof BufferedInputStream) && !(inputStream instanceof SharedInputStream)) {
                inputStream = new BufferedInputStream(inputStream);
            }
            SharedInputStream sharedInputStream2 = inputStream instanceof SharedInputStream ? (SharedInputStream) inputStream : null;
            String str = (this.ignoreExistingBoundaryParameter || (parameter = new ContentType(this.contentType).getParameter("boundary")) == null) ? null : "--" + parameter;
            if (str == null && !this.ignoreMissingBoundaryParameter && !this.ignoreExistingBoundaryParameter) {
                throw new ParseException("Missing boundary parameter");
            }
            try {
                try {
                    LineInputStream lineInputStream2 = new LineInputStream(inputStream);
                    StringBuilder sb = null;
                    while (true) {
                        line = lineInputStream2.readLine();
                        z = false;
                        if (line == null) {
                            break;
                        }
                        int length = line.length() - 1;
                        while (length >= 0) {
                            char cCharAt = line.charAt(length);
                            if (cCharAt != ' ' && cCharAt != '\t') {
                                break;
                            } else {
                                length--;
                            }
                        }
                        line = line.substring(0, length + 1);
                        if (str != null) {
                            if (line.equals(str)) {
                                break;
                            }
                            if (line.length() == str.length() + 2 && line.startsWith(str) && line.endsWith("--")) {
                                line = null;
                                break;
                            }
                            if (line.length() <= 0) {
                                if (sb == null) {
                                    sb = new StringBuilder(line.length() + 2);
                                }
                                sb.append(line);
                                sb.append(System.lineSeparator());
                            }
                        } else {
                            if (line.length() > 2 && line.startsWith("--") && (line.length() <= 4 || !allDashes(line))) {
                                str = line;
                                break;
                            }
                            if (line.length() <= 0) {
                                if (sb == null) {
                                    sb = new StringBuilder(line.length() + 2);
                                }
                                sb.append(line);
                                sb.append(System.lineSeparator());
                            }
                        }
                    }
                    if (sb != null) {
                        this.preamble = sb.toString();
                    }
                    if (line == null) {
                        if (!this.allowEmpty) {
                            throw new ParseException("Missing start boundary");
                        }
                        try {
                            inputStream.close();
                        } catch (IOException unused) {
                        }
                        return;
                    }
                    byte[] bytes = ASCIIUtility.getBytes(str);
                    int length2 = bytes.length;
                    int[] iArr = new int[256];
                    int i4 = 0;
                    while (i4 < length2) {
                        int i5 = bytes[i4] & 255;
                        i4++;
                        iArr[i5] = i4;
                    }
                    int[] iArr2 = new int[length2];
                    for (int i6 = length2; i6 > 0; i6--) {
                        int i7 = length2 - 1;
                        while (true) {
                            if (i7 < i6) {
                                while (i7 > 0) {
                                    i7--;
                                    iArr2[i7] = i6;
                                }
                                break;
                            } else {
                                if (bytes[i7] != bytes[i7 - i6]) {
                                    break;
                                }
                                iArr2[i7 - 1] = i6;
                                i7--;
                            }
                        }
                    }
                    int i8 = length2 - 1;
                    iArr2[i8] = 1;
                    long position = 0;
                    boolean z2 = false;
                    long position2 = 0;
                    while (!z2) {
                        if (sharedInputStream2 != null) {
                            position = sharedInputStream2.getPosition();
                            do {
                                line2 = lineInputStream2.readLine();
                                if (line2 == null) {
                                    break;
                                }
                            } while (line2.length() > 0);
                            if (line2 == null) {
                                if (!this.ignoreMissingEndBoundary) {
                                    throw new ParseException("missing multipart end boundary");
                                }
                                this.complete = z;
                                break;
                            }
                            internetHeadersCreateInternetHeaders = null;
                        } else {
                            internetHeadersCreateInternetHeaders = createInternetHeaders(inputStream);
                        }
                        if (!inputStream.markSupported()) {
                            throw new MessagingException("Stream doesn't support mark");
                        }
                        if (sharedInputStream2 == null) {
                            byteArrayOutputStream = new ByteArrayOutputStream();
                        } else {
                            position2 = sharedInputStream2.getPosition();
                            byteArrayOutputStream = null;
                        }
                        byte[] bArr2 = new byte[length2];
                        byte[] bArr3 = new byte[length2];
                        ?? r10 = z;
                        boolean z3 = true;
                        ?? r22 = byteArrayOutputStream;
                        while (true) {
                            inputStream.mark(length2 + PointerIconCompat.TYPE_WAIT);
                            bArr = bytes;
                            fully = readFully(inputStream, bArr2, 0, length2);
                            if (fully < length2) {
                                if (!this.ignoreMissingEndBoundary) {
                                    throw new ParseException("missing multipart end boundary");
                                }
                                if (sharedInputStream2 != null) {
                                    position2 = sharedInputStream2.getPosition();
                                }
                                this.complete = false;
                                i = i8;
                                lineInputStream = lineInputStream2;
                                j = position2;
                                z2 = true;
                                i2 = 0;
                                r21 = r22;
                                break;
                            }
                            int i9 = i8;
                            while (true) {
                                if (i9 < 0) {
                                    i = i8;
                                    lineInputStream = lineInputStream2;
                                    break;
                                }
                                i = i8;
                                lineInputStream = lineInputStream2;
                                if (bArr2[i9] != bArr[i9]) {
                                    break;
                                }
                                i9--;
                                i8 = i;
                                lineInputStream2 = lineInputStream;
                            }
                            if (i9 < 0) {
                                if (z3 || !((b = bArr3[r10 - 1]) == 13 || b == 10)) {
                                    i2 = 0;
                                } else {
                                    i2 = (b == 10 && r10 >= 2 && bArr3[r10 + (-2)] == 13) ? 2 : 1;
                                }
                                if (z3 || i2 > 0) {
                                    if (sharedInputStream2 != null) {
                                        position2 = (sharedInputStream2.getPosition() - ((long) length2)) - ((long) i2);
                                    }
                                    int i10 = inputStream.read();
                                    if (i10 != 45 || inputStream.read() != 45) {
                                        int i11 = i10;
                                        r22 = r22;
                                        while (true) {
                                            if (i11 != 32 && i11 != 9) {
                                                break;
                                            }
                                            internetHeadersCreateInternetHeaders = internetHeadersCreateInternetHeaders;
                                            sharedInputStream2 = sharedInputStream2;
                                            r22 = r22;
                                            i11 = inputStream.read();
                                        }
                                        if (i11 != 10) {
                                            if (i11 == 13) {
                                                inputStream.mark(1);
                                                if (inputStream.read() != 10) {
                                                    inputStream.reset();
                                                }
                                            }
                                        }
                                        j = position2;
                                        r21 = r22;
                                        break;
                                    }
                                    this.complete = true;
                                    j = position2;
                                    z2 = true;
                                    r21 = r22;
                                    break;
                                }
                                ?? r12 = r22;
                                sharedInputStream = sharedInputStream2;
                                internetHeaders = internetHeadersCreateInternetHeaders;
                                r4 = r12;
                                i9 = 0;
                            } else {
                                r4 = r22;
                                sharedInputStream = sharedInputStream2;
                                internetHeaders = internetHeadersCreateInternetHeaders;
                            }
                            int iMax = Math.max((i9 + 1) - iArr[bArr2[i9] & 127], iArr2[i9]);
                            if (iMax < 2) {
                                if (sharedInputStream == null && r10 > 1) {
                                    r4.write(bArr3, 0, r10 - 1);
                                }
                                inputStream.reset();
                                byte[] bArr4 = bArr3;
                                skipFully(inputStream, 1L);
                                if (r10 >= 1) {
                                    bArr4[0] = bArr4[r10 - 1];
                                    bArr4[1] = bArr2[0];
                                    bArr3 = bArr4;
                                    i3 = 2;
                                } else {
                                    bArr4[0] = bArr2[0];
                                    bArr3 = bArr4;
                                    i3 = 1;
                                }
                            } else {
                                byte[] bArr5 = bArr3;
                                if (r10 > 0 && sharedInputStream == null) {
                                    r4.write(bArr5, 0, r10);
                                }
                                inputStream.reset();
                                skipFully(inputStream, iMax);
                                i3 = iMax;
                                bArr3 = bArr2;
                                bArr2 = bArr5;
                            }
                            internetHeadersCreateInternetHeaders = internetHeaders;
                            sharedInputStream2 = sharedInputStream;
                            bytes = bArr;
                            lineInputStream2 = lineInputStream;
                            z3 = false;
                            r22 = r4;
                            i8 = i;
                            r10 = i3;
                        }
                        if (sharedInputStream2 != null) {
                            mimeBodyPartCreateMimeBodyPart = createMimeBodyPartIs(sharedInputStream2.newStream(position, j));
                            sharedInputStream2 = sharedInputStream2;
                        } else {
                            int i12 = r10 - i2;
                            if (i12 > 0) {
                                ?? r13 = r21;
                                r13.write(bArr3, 0, i12);
                                r11 = r13;
                            } else {
                                r11 = r21;
                            }
                            if (!this.complete && fully > 0) {
                                r11.write(bArr2, 0, fully);
                            }
                            mimeBodyPartCreateMimeBodyPart = createMimeBodyPart(internetHeadersCreateInternetHeaders, r11.toByteArray());
                        }
                        super.addBodyPart(mimeBodyPartCreateMimeBodyPart);
                        position2 = j;
                        sharedInputStream2 = sharedInputStream2;
                        bytes = bArr;
                        i8 = i;
                        lineInputStream2 = lineInputStream;
                        z = false;
                    }
                    try {
                        inputStream.close();
                    } catch (IOException unused2) {
                    }
                    this.parsed = true;
                } catch (IOException e) {
                    throw new MessagingException("IO Error", e);
                }
            } catch (Throwable th) {
                try {
                    inputStream.close();
                } catch (IOException unused3) {
                }
                throw th;
            }
        } catch (Exception e2) {
            throw new MessagingException("No inputstream from datasource", e2);
        }
    }

    private static boolean allDashes(String str) {
        for (int i = 0; i < str.length(); i++) {
            if (str.charAt(i) != '-') {
                return false;
            }
        }
        return true;
    }

    private static int readFully(InputStream inputStream, byte[] bArr, int i, int i2) throws IOException {
        int i3 = 0;
        if (i2 == 0) {
            return 0;
        }
        while (i2 > 0) {
            int i4 = inputStream.read(bArr, i, i2);
            if (i4 <= 0) {
                break;
            }
            i += i4;
            i3 += i4;
            i2 -= i4;
        }
        if (i3 > 0) {
            return i3;
        }
        return -1;
    }

    private void skipFully(InputStream inputStream, long j) throws IOException {
        while (j > 0) {
            long jSkip = inputStream.skip(j);
            if (jSkip <= 0) {
                throw new EOFException("can't skip");
            }
            j -= jSkip;
        }
    }

    protected InternetHeaders createInternetHeaders(InputStream inputStream) throws MessagingException {
        return new InternetHeaders(inputStream);
    }

    protected MimeBodyPart createMimeBodyPart(InternetHeaders internetHeaders, byte[] bArr) throws MessagingException {
        return new MimeBodyPart(internetHeaders, bArr);
    }

    protected MimeBodyPart createMimeBodyPart(InputStream inputStream) throws MessagingException {
        return new MimeBodyPart(inputStream);
    }

    private MimeBodyPart createMimeBodyPartIs(InputStream inputStream) throws MessagingException {
        try {
            return createMimeBodyPart(inputStream);
        } finally {
            try {
                inputStream.close();
            } catch (IOException unused) {
            }
        }
    }
}
