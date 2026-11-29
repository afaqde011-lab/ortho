package com.sun.mail.util.logging;

import androidx.core.app.NotificationCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.InvocationTargetException;
import java.net.InetAddress;
import java.net.URLConnection;
import java.net.UnknownHostException;
import java.nio.charset.Charset;
import java.nio.charset.IllegalCharsetNameException;
import java.security.AccessController;
import java.security.PrivilegedAction;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Properties;
import java.util.ResourceBundle;
import java.util.logging.ErrorManager;
import java.util.logging.Filter;
import java.util.logging.Formatter;
import java.util.logging.Handler;
import java.util.logging.Level;
import java.util.logging.LogRecord;
import java.util.logging.SimpleFormatter;
import javax.activation.DataHandler;
import javax.activation.FileTypeMap;
import javax.mail.Address;
import javax.mail.Authenticator;
import javax.mail.BodyPart;
import javax.mail.Message;
import javax.mail.MessageContext;
import javax.mail.MessagingException;
import javax.mail.Multipart;
import javax.mail.Part;
import javax.mail.PasswordAuthentication;
import javax.mail.SendFailedException;
import javax.mail.Service;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.AddressException;
import javax.mail.internet.ContentType;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.mail.internet.MimePart;
import javax.mail.internet.MimeUtility;
import javax.mail.util.ByteArrayDataSource;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import net.fortuna.ical4j.model.property.RequestStatus;
import org.apache.http.HttpHeaders;
import org.apache.http.message.TokenParser;
import org.apache.http.protocol.HTTP;

/* JADX INFO: loaded from: classes5.dex */
public class MailHandler extends Handler {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int MIN_HEADER_SIZE = 1024;
    private volatile Filter[] attachmentFilters;
    private Formatter[] attachmentFormatters;
    private Formatter[] attachmentNames;
    private Authenticator auth;
    private int capacity;
    private Comparator<? super LogRecord> comparator;
    private FileTypeMap contentTypes;
    private LogRecord[] data;
    private String encoding;
    private volatile Filter filter;
    private Formatter formatter;
    private boolean isWriting;
    private Properties mailProps;
    private int[] matched;
    private Filter pushFilter;
    private Level pushLevel;
    private volatile boolean sealed;
    private Session session;
    private int size;
    private Formatter subjectFormatter;
    private static final Filter[] EMPTY_FILTERS = new Filter[0];
    private static final Formatter[] EMPTY_FORMATTERS = new Formatter[0];
    private static final int offValue = Level.OFF.intValue();
    private static final PrivilegedAction<Object> MAILHANDLER_LOADER = new GetAndSetContext(MailHandler.class);
    private static final ThreadLocal<Integer> MUTEX = new ThreadLocal<>();
    private static final Integer MUTEX_PUBLISH = -2;
    private static final Integer MUTEX_REPORT = -4;
    private static final Integer MUTEX_LINKAGE = -8;
    private volatile Level logLevel = Level.ALL;
    private volatile ErrorManager errorManager = defaultErrorManager();

    public void postConstruct() {
    }

    public MailHandler() {
        init(null);
        this.sealed = true;
        checkAccess();
    }

    public MailHandler(int i) {
        init(null);
        this.sealed = true;
        setCapacity0(i);
    }

    public MailHandler(Properties properties) throws Throwable {
        properties.getClass();
        init(properties);
        this.sealed = true;
        setMailProperties0(properties);
    }

    @Override // java.util.logging.Handler
    public boolean isLoggable(LogRecord logRecord) {
        int iIntValue = getLevel().intValue();
        if (logRecord.getLevel().intValue() < iIntValue || iIntValue == offValue) {
            return false;
        }
        Filter filter = getFilter();
        if (filter == null || filter.isLoggable(logRecord)) {
            setMatchedPart(-1);
            return true;
        }
        return isAttachmentLoggable(logRecord);
    }

    @Override // java.util.logging.Handler
    public void publish(LogRecord logRecord) {
        try {
            if (tryMutex()) {
                try {
                    if (isLoggable(logRecord)) {
                        logRecord.getSourceMethodName();
                        publish0(logRecord);
                    }
                } catch (LinkageError e) {
                    reportLinkageError(e, 1);
                }
                return;
            }
            reportUnPublishedError(logRecord);
        } finally {
            releaseMutex();
        }
    }

    private void publish0(LogRecord logRecord) {
        Message messageWriteLogRecords;
        boolean zIsPushable;
        synchronized (this) {
            int i = this.size;
            if (i == this.data.length && i < this.capacity) {
                grow();
            }
            int i2 = this.size;
            messageWriteLogRecords = null;
            if (i2 < this.data.length) {
                this.matched[i2] = getMatchedPart();
                LogRecord[] logRecordArr = this.data;
                int i3 = this.size;
                logRecordArr[i3] = logRecord;
                this.size = i3 + 1;
                zIsPushable = isPushable(logRecord);
                if (zIsPushable || this.size >= this.capacity) {
                    messageWriteLogRecords = writeLogRecords(1);
                }
            } else {
                zIsPushable = false;
            }
        }
        if (messageWriteLogRecords != null) {
            send(messageWriteLogRecords, zIsPushable, 1);
        }
    }

    private void reportUnPublishedError(LogRecord logRecord) {
        String str;
        ThreadLocal<Integer> threadLocal = MUTEX;
        Integer num = threadLocal.get();
        if (num == null || num.intValue() > MUTEX_REPORT.intValue()) {
            threadLocal.set(MUTEX_REPORT);
            if (logRecord != null) {
                try {
                    Formatter formatterCreateSimpleFormatter = createSimpleFormatter();
                    str = "Log record " + logRecord.getSequenceNumber() + " was not published. " + head(formatterCreateSimpleFormatter) + format(formatterCreateSimpleFormatter, logRecord) + tail(formatterCreateSimpleFormatter, "");
                } finally {
                    if (num != null) {
                        MUTEX.set(num);
                    } else {
                        MUTEX.remove();
                    }
                }
            } else {
                str = null;
            }
            reportError(str, new IllegalStateException("Recursive publish detected by thread " + Thread.currentThread()), 1);
            if (num != null) {
            }
        }
    }

    private boolean tryMutex() {
        ThreadLocal<Integer> threadLocal = MUTEX;
        if (threadLocal.get() != null) {
            return false;
        }
        threadLocal.set(MUTEX_PUBLISH);
        return true;
    }

    private void releaseMutex() {
        MUTEX.remove();
    }

    private int getMatchedPart() {
        Integer num = MUTEX.get();
        if (num == null || num.intValue() >= readOnlyAttachmentFilters().length) {
            num = MUTEX_PUBLISH;
        }
        return num.intValue();
    }

    private void setMatchedPart(int i) {
        Integer num = MUTEX_PUBLISH;
        ThreadLocal<Integer> threadLocal = MUTEX;
        if (num.equals(threadLocal.get())) {
            threadLocal.set(Integer.valueOf(i));
        }
    }

    private void clearMatches(int i) {
        for (int i2 = 0; i2 < this.size; i2++) {
            int[] iArr = this.matched;
            if (iArr[i2] >= i) {
                iArr[i2] = MUTEX_PUBLISH.intValue();
            }
        }
    }

    public void preDestroy() {
        push(false, 3);
    }

    public void push() {
        push(true, 2);
    }

    @Override // java.util.logging.Handler
    public void flush() {
        push(false, 2);
    }

    @Override // java.util.logging.Handler
    public void close() {
        Message messageWriteLogRecords;
        try {
            checkAccess();
            synchronized (this) {
                try {
                    messageWriteLogRecords = writeLogRecords(3);
                    this.logLevel = Level.OFF;
                    int i = this.capacity;
                    if (i > 0) {
                        this.capacity = -i;
                    }
                    if (this.size == 0 && this.data.length != 1) {
                        LogRecord[] logRecordArr = new LogRecord[1];
                        this.data = logRecordArr;
                        this.matched = new int[logRecordArr.length];
                    }
                } catch (Throwable th) {
                    this.logLevel = Level.OFF;
                    if (this.capacity > 0) {
                        this.capacity = -this.capacity;
                    }
                    if (this.size == 0 && this.data.length != 1) {
                        LogRecord[] logRecordArr2 = new LogRecord[1];
                        this.data = logRecordArr2;
                        this.matched = new int[logRecordArr2.length];
                    }
                    throw th;
                }
            }
            if (messageWriteLogRecords != null) {
                send(messageWriteLogRecords, false, 3);
            }
        } catch (LinkageError e) {
            reportLinkageError(e, 3);
        }
    }

    @Override // java.util.logging.Handler
    public void setLevel(Level level) {
        level.getClass();
        checkAccess();
        synchronized (this) {
            if (this.capacity > 0) {
                this.logLevel = level;
            }
        }
    }

    @Override // java.util.logging.Handler
    public Level getLevel() {
        return this.logLevel;
    }

    @Override // java.util.logging.Handler
    public ErrorManager getErrorManager() {
        checkAccess();
        return this.errorManager;
    }

    @Override // java.util.logging.Handler
    public void setErrorManager(ErrorManager errorManager) {
        checkAccess();
        setErrorManager0(errorManager);
    }

    private void setErrorManager0(ErrorManager errorManager) {
        errorManager.getClass();
        try {
            synchronized (this) {
                this.errorManager = errorManager;
                super.setErrorManager(errorManager);
            }
        } catch (LinkageError | RuntimeException unused) {
        }
    }

    @Override // java.util.logging.Handler
    public Filter getFilter() {
        return this.filter;
    }

    @Override // java.util.logging.Handler
    public void setFilter(Filter filter) {
        checkAccess();
        synchronized (this) {
            if (filter != this.filter) {
                clearMatches(-1);
            }
            this.filter = filter;
        }
    }

    @Override // java.util.logging.Handler
    public synchronized String getEncoding() {
        return this.encoding;
    }

    @Override // java.util.logging.Handler
    public void setEncoding(String str) throws UnsupportedEncodingException {
        checkAccess();
        setEncoding0(str);
    }

    private void setEncoding0(String str) throws UnsupportedEncodingException {
        if (str != null) {
            try {
                if (!Charset.isSupported(str)) {
                    throw new UnsupportedEncodingException(str);
                }
            } catch (IllegalCharsetNameException unused) {
                throw new UnsupportedEncodingException(str);
            }
        }
        synchronized (this) {
            this.encoding = str;
        }
    }

    @Override // java.util.logging.Handler
    public synchronized Formatter getFormatter() {
        return this.formatter;
    }

    @Override // java.util.logging.Handler
    public synchronized void setFormatter(Formatter formatter) throws SecurityException {
        checkAccess();
        if (formatter == null) {
            throw new NullPointerException();
        }
        this.formatter = formatter;
    }

    public final synchronized Level getPushLevel() {
        return this.pushLevel;
    }

    public final synchronized void setPushLevel(Level level) {
        checkAccess();
        if (level == null) {
            throw new NullPointerException();
        }
        if (this.isWriting) {
            throw new IllegalStateException();
        }
        this.pushLevel = level;
    }

    public final synchronized Filter getPushFilter() {
        return this.pushFilter;
    }

    public final synchronized void setPushFilter(Filter filter) {
        checkAccess();
        if (this.isWriting) {
            throw new IllegalStateException();
        }
        this.pushFilter = filter;
    }

    public final synchronized Comparator<? super LogRecord> getComparator() {
        return this.comparator;
    }

    public final synchronized void setComparator(Comparator<? super LogRecord> comparator) {
        checkAccess();
        if (this.isWriting) {
            throw new IllegalStateException();
        }
        this.comparator = comparator;
    }

    public final synchronized int getCapacity() {
        return Math.abs(this.capacity);
    }

    public final synchronized Authenticator getAuthenticator() {
        checkAccess();
        return this.auth;
    }

    public final void setAuthenticator(Authenticator authenticator) throws Throwable {
        setAuthenticator0(authenticator);
    }

    public final void setAuthenticator(char... cArr) throws Throwable {
        if (cArr == null) {
            setAuthenticator0(null);
        } else {
            setAuthenticator0(DefaultAuthenticator.of(new String(cArr)));
        }
    }

    private void setAuthenticator0(Authenticator authenticator) throws Throwable {
        Session sessionUpdateSession;
        checkAccess();
        synchronized (this) {
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            this.auth = authenticator;
            sessionUpdateSession = updateSession();
        }
        verifySettings(sessionUpdateSession);
    }

    public final void setMailProperties(Properties properties) throws Throwable {
        setMailProperties0(properties);
    }

    private void setMailProperties0(Properties properties) throws Throwable {
        Session sessionUpdateSession;
        checkAccess();
        Properties properties2 = (Properties) properties.clone();
        synchronized (this) {
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            this.mailProps = properties2;
            sessionUpdateSession = updateSession();
        }
        verifySettings(sessionUpdateSession);
    }

    public final Properties getMailProperties() {
        Properties properties;
        checkAccess();
        synchronized (this) {
            properties = this.mailProps;
        }
        return (Properties) properties.clone();
    }

    public final Filter[] getAttachmentFilters() {
        return (Filter[]) readOnlyAttachmentFilters().clone();
    }

    public final void setAttachmentFilters(Filter... filterArr) {
        Filter[] filterArrEmptyFilterArray;
        checkAccess();
        if (filterArr.length == 0) {
            filterArrEmptyFilterArray = emptyFilterArray();
        } else {
            filterArrEmptyFilterArray = (Filter[]) Arrays.copyOf(filterArr, filterArr.length, Filter[].class);
        }
        synchronized (this) {
            Formatter[] formatterArr = this.attachmentFormatters;
            if (formatterArr.length != filterArrEmptyFilterArray.length) {
                throw attachmentMismatch(formatterArr.length, filterArrEmptyFilterArray.length);
            }
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            if (this.size != 0) {
                for (int i = 0; i < filterArrEmptyFilterArray.length; i++) {
                    if (filterArrEmptyFilterArray[i] != this.attachmentFilters[i]) {
                        clearMatches(i);
                        break;
                    }
                }
            }
            this.attachmentFilters = filterArrEmptyFilterArray;
        }
    }

    public final Formatter[] getAttachmentFormatters() {
        Formatter[] formatterArr;
        synchronized (this) {
            formatterArr = this.attachmentFormatters;
        }
        return (Formatter[]) formatterArr.clone();
    }

    public final void setAttachmentFormatters(Formatter... formatterArr) {
        Formatter[] formatterArrEmptyFormatterArray;
        checkAccess();
        if (formatterArr.length == 0) {
            formatterArrEmptyFormatterArray = emptyFormatterArray();
        } else {
            formatterArrEmptyFormatterArray = (Formatter[]) Arrays.copyOf(formatterArr, formatterArr.length, Formatter[].class);
            for (int i = 0; i < formatterArrEmptyFormatterArray.length; i++) {
                if (formatterArrEmptyFormatterArray[i] == null) {
                    throw new NullPointerException(atIndexMsg(i));
                }
            }
        }
        synchronized (this) {
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            this.attachmentFormatters = formatterArrEmptyFormatterArray;
            alignAttachmentFilters();
            alignAttachmentNames();
        }
    }

    public final Formatter[] getAttachmentNames() {
        Formatter[] formatterArr;
        synchronized (this) {
            formatterArr = this.attachmentNames;
        }
        return (Formatter[]) formatterArr.clone();
    }

    public final void setAttachmentNames(String... strArr) {
        Formatter[] formatterArrEmptyFormatterArray;
        checkAccess();
        if (strArr.length == 0) {
            formatterArrEmptyFormatterArray = emptyFormatterArray();
        } else {
            formatterArrEmptyFormatterArray = new Formatter[strArr.length];
        }
        for (int i = 0; i < strArr.length; i++) {
            String str = strArr[i];
            if (str != null) {
                if (str.length() > 0) {
                    formatterArrEmptyFormatterArray[i] = TailNameFormatter.of(str);
                } else {
                    throw new IllegalArgumentException(atIndexMsg(i));
                }
            } else {
                throw new NullPointerException(atIndexMsg(i));
            }
        }
        synchronized (this) {
            Formatter[] formatterArr = this.attachmentFormatters;
            if (formatterArr.length != strArr.length) {
                throw attachmentMismatch(formatterArr.length, strArr.length);
            }
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            this.attachmentNames = formatterArrEmptyFormatterArray;
        }
    }

    public final void setAttachmentNames(Formatter... formatterArr) {
        Formatter[] formatterArrEmptyFormatterArray;
        checkAccess();
        if (formatterArr.length == 0) {
            formatterArrEmptyFormatterArray = emptyFormatterArray();
        } else {
            formatterArrEmptyFormatterArray = (Formatter[]) Arrays.copyOf(formatterArr, formatterArr.length, Formatter[].class);
        }
        for (int i = 0; i < formatterArrEmptyFormatterArray.length; i++) {
            if (formatterArrEmptyFormatterArray[i] == null) {
                throw new NullPointerException(atIndexMsg(i));
            }
        }
        synchronized (this) {
            Formatter[] formatterArr2 = this.attachmentFormatters;
            if (formatterArr2.length != formatterArrEmptyFormatterArray.length) {
                throw attachmentMismatch(formatterArr2.length, formatterArrEmptyFormatterArray.length);
            }
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            this.attachmentNames = formatterArrEmptyFormatterArray;
        }
    }

    public final synchronized Formatter getSubject() {
        return this.subjectFormatter;
    }

    public final void setSubject(String str) {
        if (str != null) {
            setSubject(TailNameFormatter.of(str));
        } else {
            checkAccess();
            throw null;
        }
    }

    public final void setSubject(Formatter formatter) {
        checkAccess();
        formatter.getClass();
        synchronized (this) {
            if (this.isWriting) {
                throw new IllegalStateException();
            }
            this.subjectFormatter = formatter;
        }
    }

    @Override // java.util.logging.Handler
    protected void reportError(String str, Exception exc, int i) {
        try {
            if (str != null) {
                this.errorManager.error(Level.SEVERE.getName().concat(": ").concat(str), exc, i);
            } else {
                this.errorManager.error(null, exc, i);
            }
        } catch (LinkageError | RuntimeException e) {
            reportLinkageError(e, i);
        }
    }

    private void checkAccess() {
        if (this.sealed) {
            LogManagerProperties.checkLogManagerAccess();
        }
    }

    final String contentTypeOf(CharSequence charSequence) {
        if (isEmpty(charSequence)) {
            return null;
        }
        if (charSequence.length() > 25) {
            charSequence = charSequence.subSequence(0, 25);
        }
        try {
            return URLConnection.guessContentTypeFromStream(new ByteArrayInputStream(charSequence.toString().getBytes(getEncodingName())));
        } catch (IOException e) {
            reportError(e.getMessage(), e, 5);
            return null;
        }
    }

    final String contentTypeOf(Formatter formatter) {
        String name;
        String lowerCase;
        int iIndexOf;
        if (formatter == null) {
            return null;
        }
        String contentType = getContentType(formatter.getClass().getName());
        if (contentType != null) {
            return contentType;
        }
        for (Class<?> superclass = formatter.getClass(); superclass != Formatter.class; superclass = superclass.getSuperclass()) {
            try {
                name = superclass.getSimpleName();
                while (true) {
                    int iIndexOf2 = lowerCase.indexOf("ml", iIndexOf);
                    if (iIndexOf2 > -1) {
                        if (iIndexOf2 > 0) {
                            int i = iIndexOf2 - 1;
                            if (lowerCase.charAt(i) == 'x') {
                                return "application/xml";
                            }
                            if (iIndexOf2 > 1 && lowerCase.charAt(iIndexOf2 - 2) == 'h' && lowerCase.charAt(i) == 't') {
                                return "text/html";
                            }
                        }
                        iIndexOf = iIndexOf2 + 2;
                    }
                }
            } catch (InternalError unused) {
                name = superclass.getName();
            }
            lowerCase = name.toLowerCase(Locale.ENGLISH);
            iIndexOf = lowerCase.indexOf(36) + 1;
        }
        return null;
    }

    final boolean isMissingContent(Message message, Throwable th) {
        Object andSetContextClassLoader = getAndSetContextClassLoader(MAILHANDLER_LOADER);
        try {
            try {
                message.writeTo(new ByteArrayOutputStream(1024));
            } catch (RuntimeException e) {
                throw e;
            } catch (Exception e2) {
                String message2 = e2.getMessage();
                if (!isEmpty(message2)) {
                    int i = 0;
                    while (th != null) {
                        if (e2.getClass() != th.getClass() || !message2.equals(th.getMessage())) {
                            Throwable cause = th.getCause();
                            th = (cause == null && (th instanceof MessagingException)) ? ((MessagingException) th).getNextException() : cause;
                            i++;
                            if (i == 65536) {
                                break;
                            }
                        } else {
                            getAndSetContextClassLoader(andSetContextClassLoader);
                            return true;
                        }
                    }
                }
            }
            getAndSetContextClassLoader(andSetContextClassLoader);
            return false;
        } catch (Throwable th2) {
            getAndSetContextClassLoader(andSetContextClassLoader);
            throw th2;
        }
    }

    private void reportError(Message message, Exception exc, int i) {
        try {
            try {
                this.errorManager.error(toRawString(message), exc, i);
            } catch (RuntimeException e) {
                reportError(toMsgString(e), exc, i);
            } catch (Exception e2) {
                reportError(toMsgString(e2), exc, i);
            }
        } catch (LinkageError e3) {
            reportLinkageError(e3, i);
        }
    }

    private void reportLinkageError(Throwable th, int i) {
        if (th == null) {
            throw new NullPointerException(String.valueOf(i));
        }
        ThreadLocal<Integer> threadLocal = MUTEX;
        Integer num = threadLocal.get();
        if (num == null || num.intValue() > MUTEX_LINKAGE.intValue()) {
            threadLocal.set(MUTEX_LINKAGE);
            try {
                Thread.currentThread().getUncaughtExceptionHandler().uncaughtException(Thread.currentThread(), th);
                if (num != null) {
                    threadLocal.set(num);
                } else {
                    threadLocal.remove();
                }
            } catch (LinkageError | RuntimeException unused) {
                if (num != null) {
                    MUTEX.set(num);
                } else {
                    MUTEX.remove();
                }
            } catch (Throwable th2) {
                if (num != null) {
                    MUTEX.set(num);
                } else {
                    MUTEX.remove();
                }
                throw th2;
            }
        }
    }

    private String getContentType(String str) {
        String contentType = this.contentTypes.getContentType(str);
        if ("application/octet-stream".equalsIgnoreCase(contentType)) {
            return null;
        }
        return contentType;
    }

    private String getEncodingName() {
        String encoding = getEncoding();
        return encoding == null ? MimeUtility.getDefaultJavaCharset() : encoding;
    }

    private void setContent(MimePart mimePart, CharSequence charSequence, String str) throws MessagingException {
        String encodingName = getEncodingName();
        if (str != null && !HTTP.PLAIN_TEXT_TYPE.equalsIgnoreCase(str)) {
            try {
                mimePart.setDataHandler(new DataHandler(new ByteArrayDataSource(charSequence.toString(), contentWithEncoding(str, encodingName))));
                return;
            } catch (IOException e) {
                reportError(e.getMessage(), e, 5);
                mimePart.setText(charSequence.toString(), encodingName);
                return;
            }
        }
        mimePart.setText(charSequence.toString(), MimeUtility.mimeCharset(encodingName));
    }

    private String contentWithEncoding(String str, String str2) {
        try {
            ContentType contentType = new ContentType(str);
            contentType.setParameter("charset", MimeUtility.mimeCharset(str2));
            String string = contentType.toString();
            return !isEmpty(string) ? string : str;
        } catch (MessagingException e) {
            reportError(str, e, 5);
            return str;
        }
    }

    private synchronized void setCapacity0(int i) {
        checkAccess();
        if (i <= 0) {
            throw new IllegalArgumentException("Capacity must be greater than zero.");
        }
        if (this.isWriting) {
            throw new IllegalStateException();
        }
        if (this.capacity < 0) {
            this.capacity = -i;
        } else {
            this.capacity = i;
        }
    }

    private Filter[] readOnlyAttachmentFilters() {
        return this.attachmentFilters;
    }

    private static Formatter[] emptyFormatterArray() {
        return EMPTY_FORMATTERS;
    }

    private static Filter[] emptyFilterArray() {
        return EMPTY_FILTERS;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    private boolean alignAttachmentNames() {
        boolean z;
        int length = this.attachmentFormatters.length;
        Formatter[] formatterArr = this.attachmentNames;
        int length2 = formatterArr.length;
        if (length2 != length) {
            this.attachmentNames = (Formatter[]) Arrays.copyOf(formatterArr, length, Formatter[].class);
            if (length2 != 0) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = false;
        }
        if (length == 0) {
            this.attachmentNames = emptyFormatterArray();
            return z;
        }
        for (int i = 0; i < length; i++) {
            Formatter[] formatterArr2 = this.attachmentNames;
            if (formatterArr2[i] == null) {
                formatterArr2[i] = TailNameFormatter.of(toString(this.attachmentFormatters[i]));
            }
        }
        return z;
    }

    private boolean alignAttachmentFilters() {
        int length = this.attachmentFormatters.length;
        int length2 = this.attachmentFilters.length;
        boolean z = false;
        if (length2 != length) {
            this.attachmentFilters = (Filter[]) Arrays.copyOf(this.attachmentFilters, length, Filter[].class);
            clearMatches(length2);
            z = length2 != 0;
            Filter filter = this.filter;
            if (filter != null) {
                while (length2 < length) {
                    this.attachmentFilters[length2] = filter;
                    length2++;
                }
            }
        }
        if (length == 0) {
            this.attachmentFilters = emptyFilterArray();
        }
        return z;
    }

    private void reset() {
        int i = this.size;
        LogRecord[] logRecordArr = this.data;
        if (i < logRecordArr.length) {
            Arrays.fill(logRecordArr, 0, i, (Object) null);
        } else {
            Arrays.fill(logRecordArr, (Object) null);
        }
        this.size = 0;
    }

    private void grow() {
        LogRecord[] logRecordArr = this.data;
        int length = logRecordArr.length;
        int i = (length >> 1) + length + 1;
        int i2 = this.capacity;
        if (i > i2 || i < length) {
            i = i2;
        }
        this.data = (LogRecord[]) Arrays.copyOf(logRecordArr, i, LogRecord[].class);
        this.matched = Arrays.copyOf(this.matched, i);
    }

    private synchronized void init(Properties properties) {
        String name = getClass().getName();
        this.mailProps = new Properties();
        Object andSetContextClassLoader = getAndSetContextClassLoader(MAILHANDLER_LOADER);
        try {
            this.contentTypes = FileTypeMap.getDefaultFileTypeMap();
            getAndSetContextClassLoader(andSetContextClassLoader);
            initErrorManager(name);
            initLevel(name);
            initFilter(name);
            initCapacity(name);
            initAuthenticator(name);
            initEncoding(name);
            initFormatter(name);
            initComparator(name);
            initPushLevel(name);
            initPushFilter(name);
            initSubject(name);
            initAttachmentFormaters(name);
            initAttachmentFilters(name);
            initAttachmentNames(name);
            if (properties == null && LogManagerProperties.fromLogManager(name.concat(".verify")) != null) {
                verifySettings(initSession());
            }
            intern();
        } catch (Throwable th) {
            getAndSetContextClassLoader(andSetContextClassLoader);
            throw th;
        }
    }

    private void intern() {
        int i;
        try {
            Map<Object, Object> map = new HashMap<>();
            try {
                try {
                    intern(map, this.errorManager);
                    while (true) {
                        Object[] objArr = this.attachmentFormatters;
                        if (i >= objArr.length) {
                            return;
                        }
                        Object obj = objArr[i];
                        Object objIntern = intern(map, obj);
                        if (objIntern != obj && (objIntern instanceof Formatter)) {
                            this.attachmentFormatters[i] = (Formatter) objIntern;
                        }
                        Object obj2 = this.attachmentFilters[i];
                        Object objIntern2 = intern(map, obj2);
                        if (objIntern2 != obj2 && (objIntern2 instanceof Filter)) {
                            this.attachmentFilters[i] = (Filter) objIntern2;
                        }
                        Object obj3 = this.attachmentNames[i];
                        Object objIntern3 = intern(map, obj3);
                        if (objIntern3 != obj3 && (objIntern3 instanceof Formatter)) {
                            this.attachmentNames[i] = (Formatter) objIntern3;
                        }
                        i++;
                    }
                } catch (SecurityException e) {
                    reportError(e.getMessage(), e, 4);
                }
                Object obj4 = this.filter;
                Object objIntern4 = intern(map, obj4);
                if (objIntern4 != obj4 && (objIntern4 instanceof Filter)) {
                    this.filter = (Filter) objIntern4;
                }
                Object obj5 = this.formatter;
                Object objIntern5 = intern(map, obj5);
                if (objIntern5 != obj5 && (objIntern5 instanceof Formatter)) {
                    this.formatter = (Formatter) objIntern5;
                }
            } catch (SecurityException e2) {
                reportError(e2.getMessage(), e2, 4);
            }
            Object obj6 = this.subjectFormatter;
            Object objIntern6 = intern(map, obj6);
            if (objIntern6 != obj6 && (objIntern6 instanceof Formatter)) {
                this.subjectFormatter = (Formatter) objIntern6;
            }
            Object obj7 = this.pushFilter;
            Object objIntern7 = intern(map, obj7);
            if (objIntern7 != obj7 && (objIntern7 instanceof Filter)) {
                this.pushFilter = (Filter) objIntern7;
            }
            i = 0;
        } catch (Exception e3) {
            reportError(e3.getMessage(), e3, 4);
        } catch (LinkageError e4) {
            reportError(e4.getMessage(), new InvocationTargetException(e4), 4);
        }
    }

    private Object intern(Map<Object, Object> map, Object obj) throws Exception {
        if (obj == null) {
            return null;
        }
        Object objNewInstance = obj.getClass().getName().equals(TailNameFormatter.class.getName()) ? obj : obj.getClass().getConstructor(null).newInstance(null);
        if (objNewInstance.getClass() == obj.getClass()) {
            Object obj2 = map.get(objNewInstance);
            if (obj2 == null) {
                boolean zEquals = objNewInstance.equals(obj);
                boolean zEquals2 = obj.equals(objNewInstance);
                if (zEquals && zEquals2) {
                    Object objPut = map.put(obj, obj);
                    if (objPut != null) {
                        reportNonDiscriminating(objNewInstance, objPut);
                        Object objRemove = map.remove(objNewInstance);
                        if (objRemove != obj) {
                            reportNonDiscriminating(objNewInstance, objRemove);
                            map.clear();
                            return obj;
                        }
                    }
                } else if (zEquals != zEquals2) {
                    reportNonSymmetric(obj, objNewInstance);
                    return obj;
                }
            } else {
                if (obj.getClass() == obj2.getClass()) {
                    return obj2;
                }
                reportNonDiscriminating(obj, obj2);
            }
        }
        return obj;
    }

    private static Formatter createSimpleFormatter() {
        return (Formatter) Formatter.class.cast(new SimpleFormatter());
    }

    private static boolean isEmpty(CharSequence charSequence) {
        return charSequence == null || charSequence.length() == 0;
    }

    private static boolean hasValue(String str) {
        return (isEmpty(str) || AbstractJsonLexerKt.NULL.equalsIgnoreCase(str)) ? false : true;
    }

    private void initAttachmentFilters(String str) {
        String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".attachment.filters"));
        if (!isEmpty(strFromLogManager)) {
            String[] strArrSplit = strFromLogManager.split(",");
            int length = strArrSplit.length;
            Filter[] filterArr = new Filter[length];
            for (int i = 0; i < length; i++) {
                String strTrim = strArrSplit[i].trim();
                strArrSplit[i] = strTrim;
                if (!AbstractJsonLexerKt.NULL.equalsIgnoreCase(strTrim)) {
                    try {
                        filterArr[i] = LogManagerProperties.newFilter(strArrSplit[i]);
                    } catch (SecurityException e) {
                        throw e;
                    } catch (Exception e2) {
                        reportError(e2.getMessage(), e2, 4);
                    }
                }
            }
            this.attachmentFilters = filterArr;
            if (alignAttachmentFilters()) {
                reportError("Attachment filters.", attachmentMismatch("Length mismatch."), 4);
                return;
            }
            return;
        }
        this.attachmentFilters = emptyFilterArray();
        alignAttachmentFilters();
    }

    private void initAttachmentFormaters(String str) {
        Formatter[] formatterArrEmptyFormatterArray;
        String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".attachment.formatters"));
        if (!isEmpty(strFromLogManager)) {
            String[] strArrSplit = strFromLogManager.split(",");
            if (strArrSplit.length == 0) {
                formatterArrEmptyFormatterArray = emptyFormatterArray();
            } else {
                formatterArrEmptyFormatterArray = new Formatter[strArrSplit.length];
            }
            for (int i = 0; i < formatterArrEmptyFormatterArray.length; i++) {
                String strTrim = strArrSplit[i].trim();
                strArrSplit[i] = strTrim;
                if (!AbstractJsonLexerKt.NULL.equalsIgnoreCase(strTrim)) {
                    try {
                        Formatter formatterNewFormatter = LogManagerProperties.newFormatter(strArrSplit[i]);
                        formatterArrEmptyFormatterArray[i] = formatterNewFormatter;
                        if (formatterNewFormatter instanceof TailNameFormatter) {
                            reportError("Attachment formatter.", new ClassNotFoundException(formatterArrEmptyFormatterArray[i].toString()), 4);
                            formatterArrEmptyFormatterArray[i] = createSimpleFormatter();
                        }
                    } catch (SecurityException e) {
                        throw e;
                    } catch (Exception e2) {
                        reportError(e2.getMessage(), e2, 4);
                        formatterArrEmptyFormatterArray[i] = createSimpleFormatter();
                    }
                } else {
                    reportError("Attachment formatter.", new NullPointerException(atIndexMsg(i)), 4);
                    formatterArrEmptyFormatterArray[i] = createSimpleFormatter();
                }
            }
            this.attachmentFormatters = formatterArrEmptyFormatterArray;
            return;
        }
        this.attachmentFormatters = emptyFormatterArray();
    }

    private void initAttachmentNames(String str) {
        String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".attachment.names"));
        if (!isEmpty(strFromLogManager)) {
            String[] strArrSplit = strFromLogManager.split(",");
            int length = strArrSplit.length;
            Formatter[] formatterArr = new Formatter[length];
            for (int i = 0; i < length; i++) {
                String strTrim = strArrSplit[i].trim();
                strArrSplit[i] = strTrim;
                if (!AbstractJsonLexerKt.NULL.equalsIgnoreCase(strTrim)) {
                    try {
                        try {
                            formatterArr[i] = LogManagerProperties.newFormatter(strArrSplit[i]);
                        } catch (ClassCastException | ClassNotFoundException unused) {
                            formatterArr[i] = TailNameFormatter.of(strArrSplit[i]);
                        }
                    } catch (SecurityException e) {
                        throw e;
                    } catch (Exception e2) {
                        reportError(e2.getMessage(), e2, 4);
                    }
                } else {
                    reportError("Attachment names.", new NullPointerException(atIndexMsg(i)), 4);
                }
            }
            this.attachmentNames = formatterArr;
            if (alignAttachmentNames()) {
                reportError("Attachment names.", attachmentMismatch("Length mismatch."), 4);
                return;
            }
            return;
        }
        this.attachmentNames = emptyFormatterArray();
        alignAttachmentNames();
    }

    private void initAuthenticator(String str) {
        String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".authenticator"));
        if (strFromLogManager == null || AbstractJsonLexerKt.NULL.equalsIgnoreCase(strFromLogManager)) {
            return;
        }
        if (strFromLogManager.length() != 0) {
            try {
                this.auth = (Authenticator) LogManagerProperties.newObjectFrom(strFromLogManager, Authenticator.class);
                return;
            } catch (ClassCastException | ClassNotFoundException unused) {
                this.auth = DefaultAuthenticator.of(strFromLogManager);
                return;
            } catch (SecurityException e) {
                throw e;
            } catch (Exception e2) {
                reportError(e2.getMessage(), e2, 4);
                return;
            }
        }
        this.auth = DefaultAuthenticator.of(strFromLogManager);
    }

    private void initLevel(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".level"));
            if (strFromLogManager != null) {
                this.logLevel = Level.parse(strFromLogManager);
            } else {
                this.logLevel = Level.WARNING;
            }
        } catch (SecurityException e) {
            throw e;
        } catch (RuntimeException e2) {
            reportError(e2.getMessage(), e2, 4);
            this.logLevel = Level.WARNING;
        }
    }

    private void initFilter(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".filter"));
            if (hasValue(strFromLogManager)) {
                this.filter = LogManagerProperties.newFilter(strFromLogManager);
            }
        } catch (SecurityException e) {
            throw e;
        } catch (Exception e2) {
            reportError(e2.getMessage(), e2, 4);
        }
    }

    private void initCapacity(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".capacity"));
            if (strFromLogManager != null) {
                setCapacity0(Integer.parseInt(strFromLogManager));
            } else {
                setCapacity0(1000);
            }
        } catch (SecurityException e) {
            throw e;
        } catch (RuntimeException e2) {
            reportError(e2.getMessage(), e2, 4);
        }
        if (this.capacity <= 0) {
            this.capacity = 1000;
        }
        LogRecord[] logRecordArr = new LogRecord[1];
        this.data = logRecordArr;
        this.matched = new int[logRecordArr.length];
    }

    private void initEncoding(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".encoding"));
            if (strFromLogManager != null) {
                setEncoding0(strFromLogManager);
            }
        } catch (UnsupportedEncodingException e) {
            e = e;
            reportError(e.getMessage(), e, 4);
        } catch (SecurityException e2) {
            throw e2;
        } catch (RuntimeException e3) {
            e = e3;
            reportError(e.getMessage(), e, 4);
        }
    }

    private ErrorManager defaultErrorManager() {
        ErrorManager errorManager;
        try {
            errorManager = super.getErrorManager();
        } catch (LinkageError | RuntimeException unused) {
            errorManager = null;
        }
        return errorManager == null ? new ErrorManager() : errorManager;
    }

    private void initErrorManager(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".errorManager"));
            if (strFromLogManager != null) {
                setErrorManager0(LogManagerProperties.newErrorManager(strFromLogManager));
            }
        } catch (SecurityException e) {
            throw e;
        } catch (Exception e2) {
            reportError(e2.getMessage(), e2, 4);
        }
    }

    private void initFormatter(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".formatter"));
            if (hasValue(strFromLogManager)) {
                Formatter formatterNewFormatter = LogManagerProperties.newFormatter(strFromLogManager);
                if (!(formatterNewFormatter instanceof TailNameFormatter)) {
                    this.formatter = formatterNewFormatter;
                    return;
                } else {
                    this.formatter = createSimpleFormatter();
                    return;
                }
            }
            this.formatter = createSimpleFormatter();
        } catch (SecurityException e) {
            throw e;
        } catch (Exception e2) {
            reportError(e2.getMessage(), e2, 4);
            this.formatter = createSimpleFormatter();
        }
    }

    private void initComparator(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".comparator"));
            String strFromLogManager2 = LogManagerProperties.fromLogManager(str.concat(".comparator.reverse"));
            if (hasValue(strFromLogManager)) {
                this.comparator = LogManagerProperties.newComparator(strFromLogManager);
                if (Boolean.parseBoolean(strFromLogManager2)) {
                    this.comparator = LogManagerProperties.reverseOrder(this.comparator);
                    return;
                }
                return;
            }
            if (!isEmpty(strFromLogManager2)) {
                throw new IllegalArgumentException("No comparator to reverse.");
            }
        } catch (SecurityException e) {
            throw e;
        } catch (Exception e2) {
            reportError(e2.getMessage(), e2, 4);
        }
    }

    private void initPushLevel(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".pushLevel"));
            if (strFromLogManager != null) {
                this.pushLevel = Level.parse(strFromLogManager);
            }
        } catch (RuntimeException e) {
            reportError(e.getMessage(), e, 4);
        }
        if (this.pushLevel == null) {
            this.pushLevel = Level.OFF;
        }
    }

    private void initPushFilter(String str) {
        try {
            String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".pushFilter"));
            if (hasValue(strFromLogManager)) {
                this.pushFilter = LogManagerProperties.newFilter(strFromLogManager);
            }
        } catch (SecurityException e) {
            throw e;
        } catch (Exception e2) {
            reportError(e2.getMessage(), e2, 4);
        }
    }

    private void initSubject(String str) {
        String strFromLogManager = LogManagerProperties.fromLogManager(str.concat(".subject"));
        if (strFromLogManager == null) {
            strFromLogManager = "com.sun.mail.util.logging.CollectorFormatter";
        }
        if (hasValue(strFromLogManager)) {
            try {
                this.subjectFormatter = LogManagerProperties.newFormatter(strFromLogManager);
                return;
            } catch (ClassCastException | ClassNotFoundException unused) {
                this.subjectFormatter = TailNameFormatter.of(strFromLogManager);
                return;
            } catch (SecurityException e) {
                throw e;
            } catch (Exception e2) {
                this.subjectFormatter = TailNameFormatter.of(strFromLogManager);
                reportError(e2.getMessage(), e2, 4);
                return;
            }
        }
        this.subjectFormatter = TailNameFormatter.of(strFromLogManager);
    }

    private boolean isAttachmentLoggable(LogRecord logRecord) {
        Filter[] onlyAttachmentFilters = readOnlyAttachmentFilters();
        for (int i = 0; i < onlyAttachmentFilters.length; i++) {
            Filter filter = onlyAttachmentFilters[i];
            if (filter == null || filter.isLoggable(logRecord)) {
                setMatchedPart(i);
                return true;
            }
        }
        return false;
    }

    private boolean isPushable(LogRecord logRecord) {
        int iIntValue = getPushLevel().intValue();
        if (iIntValue == offValue || logRecord.getLevel().intValue() < iIntValue) {
            return false;
        }
        Filter pushFilter = getPushFilter();
        if (pushFilter == null) {
            return true;
        }
        int matchedPart = getMatchedPart();
        if (!(matchedPart == -1 && getFilter() == pushFilter) && (matchedPart < 0 || this.attachmentFilters[matchedPart] != pushFilter)) {
            return pushFilter.isLoggable(logRecord);
        }
        return true;
    }

    private void push(boolean z, int i) {
        try {
            if (tryMutex()) {
                try {
                    Message messageWriteLogRecords = writeLogRecords(i);
                    if (messageWriteLogRecords != null) {
                        send(messageWriteLogRecords, z, i);
                    }
                } catch (LinkageError e) {
                    reportLinkageError(e, i);
                }
                return;
            }
            reportUnPublishedError(null);
        } finally {
            releaseMutex();
        }
    }

    private void send(Message message, boolean z, int i) {
        try {
            envelopeFor(message, z);
            Object andSetContextClassLoader = getAndSetContextClassLoader(MAILHANDLER_LOADER);
            try {
                Transport.send(message);
            } finally {
                getAndSetContextClassLoader(andSetContextClassLoader);
            }
        } catch (RuntimeException e) {
            reportError(message, e, i);
        } catch (Exception e2) {
            reportError(message, e2, i);
        }
    }

    private void sort() {
        Comparator<? super LogRecord> comparator = this.comparator;
        if (comparator != null) {
            try {
                int i = this.size;
                if (i != 1) {
                    Arrays.sort(this.data, 0, i, comparator);
                    return;
                }
                LogRecord logRecord = this.data[0];
                if (comparator.compare(logRecord, logRecord) != 0) {
                    throw new IllegalArgumentException(this.comparator.getClass().getName());
                }
            } catch (RuntimeException e) {
                reportError(e.getMessage(), e, 5);
            }
        }
    }

    private Message writeLogRecords(int i) {
        try {
            synchronized (this) {
                try {
                    if (this.size <= 0 || this.isWriting) {
                        return null;
                    }
                    this.isWriting = true;
                    try {
                        Message messageWriteLogRecords0 = writeLogRecords0();
                        this.isWriting = false;
                        if (this.size > 0) {
                            reset();
                        }
                        return messageWriteLogRecords0;
                    } catch (Throwable th) {
                        this.isWriting = false;
                        if (this.size > 0) {
                            reset();
                        }
                        throw th;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        } catch (RuntimeException e) {
            reportError(e.getMessage(), e, i);
            return null;
        } catch (Exception e2) {
            reportError(e2.getMessage(), e2, i);
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v0 */
    /* JADX WARN: Type inference failed for: r12v1, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r14v0, types: [java.util.logging.LogRecord[]] */
    /* JADX WARN: Type inference failed for: r14v1, types: [java.util.Locale] */
    /* JADX WARN: Type inference failed for: r15v0, types: [java.util.logging.LogRecord] */
    /* JADX WARN: Type inference failed for: r17v0 */
    /* JADX WARN: Type inference failed for: r17v1 */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r19v0 */
    /* JADX WARN: Type inference failed for: r21v0, types: [com.sun.mail.util.logging.MailHandler] */
    /* JADX WARN: Type inference failed for: r4v20, types: [java.util.logging.Filter[]] */
    /* JADX WARN: Type inference failed for: r4v21, types: [java.util.logging.Filter] */
    /* JADX WARN: Type inference failed for: r4v9, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r5v3, types: [javax.mail.internet.MimePart] */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r7v1, types: [java.util.logging.Filter] */
    /* JADX WARN: Type inference failed for: r7v4, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r8v10 */
    /* JADX WARN: Type inference failed for: r8v11 */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v14 */
    /* JADX WARN: Type inference failed for: r8v8, types: [java.lang.CharSequence] */
    /* JADX WARN: Type inference failed for: r8v9 */
    private Message writeLogRecords0() throws Exception {
        ?? CreateBodyPart;
        int i;
        ?? r17;
        boolean z;
        sort();
        if (this.session == null) {
            initSession();
        }
        MimeMessage mimeMessage = new MimeMessage(this.session);
        int length = this.attachmentFormatters.length;
        MimeBodyPart[] mimeBodyPartArr = new MimeBodyPart[length];
        StringBuilder[] sbArr = new StringBuilder[length];
        if (length == 0) {
            mimeMessage.setDescription(descriptionFrom(getFormatter(), getFilter(), this.subjectFormatter));
            CreateBodyPart = mimeMessage;
        } else {
            mimeMessage.setDescription(descriptionFrom(this.comparator, this.pushLevel, this.pushFilter));
            CreateBodyPart = createBodyPart();
        }
        appendSubject(mimeMessage, head(this.subjectFormatter));
        Formatter formatter = getFormatter();
        ?? filter = getFilter();
        MimeBodyPart mimeBodyPart = null;
        StringBuilder sb = null;
        ?? r12 = 0;
        int i2 = 0;
        while (i2 < this.size) {
            int i3 = this.matched[i2];
            ?? r14 = this.data;
            ?? r15 = r14[i2];
            r14[i2] = mimeBodyPart;
            ?? LocaleFor = localeFor(r15);
            MimeBodyPart mimeBodyPart2 = mimeBodyPart;
            appendSubject(mimeMessage, format(this.subjectFormatter, r15));
            if (filter == 0 || i3 == -1 || length == 0 || (i3 < -1 && filter.isLoggable(r15))) {
                if (sb == null) {
                    sb = new StringBuilder();
                    sb.append(head(formatter));
                }
                sb.append(format(formatter, r15));
                if (LocaleFor != 0 && !LocaleFor.equals(r12)) {
                    appendContentLang(CreateBodyPart, LocaleFor);
                }
                r17 = filter;
                z = true;
            } else {
                r17 = mimeBodyPart2;
                z = false;
            }
            MimeBodyPart[] mimeBodyPartArr2 = mimeBodyPartArr;
            ?? r8 = r17;
            int i4 = 0;
            while (i4 < length) {
                StringBuilder[] sbArr2 = sbArr;
                ?? r4 = this.attachmentFilters[i4];
                if (r4 == 0 || r8 == r4 || i3 == i4 || (i3 < i4 && r4.isLoggable(r15))) {
                    if (r8 == 0 && r4 != 0) {
                        r8 = r4;
                    }
                    if (mimeBodyPartArr2[i4] == null) {
                        mimeBodyPartArr2[i4] = createBodyPart(i4);
                        StringBuilder sb2 = new StringBuilder();
                        sbArr2[i4] = sb2;
                        sb2.append(head(this.attachmentFormatters[i4]));
                        appendFileName(mimeBodyPartArr2[i4], head(this.attachmentNames[i4]));
                    }
                    appendFileName(mimeBodyPartArr2[i4], format(this.attachmentNames[i4], r15));
                    sbArr2[i4].append(format(this.attachmentFormatters[i4], r15));
                    if (LocaleFor != 0 && !LocaleFor.equals(r12)) {
                        appendContentLang(mimeBodyPartArr2[i4], LocaleFor);
                    }
                    z = true;
                }
                i4++;
                sbArr = sbArr2;
                r8 = r8;
            }
            StringBuilder[] sbArr3 = sbArr;
            if (z) {
                if (CreateBodyPart != mimeMessage && LocaleFor != 0 && !LocaleFor.equals(r12)) {
                    appendContentLang(mimeMessage, LocaleFor);
                }
            } else {
                reportFilterError(r15);
            }
            i2++;
            r12 = LocaleFor;
            mimeBodyPart = mimeBodyPart2;
            mimeBodyPartArr = mimeBodyPartArr2;
            sbArr = sbArr3;
        }
        MimeBodyPart[] mimeBodyPartArr3 = mimeBodyPartArr;
        ?? r19 = sbArr;
        MimeBodyPart mimeBodyPart3 = mimeBodyPart;
        this.size = 0;
        for (int i5 = length - 1; i5 >= 0; i5--) {
            MimeBodyPart mimeBodyPart4 = mimeBodyPartArr3[i5];
            if (mimeBodyPart4 != null) {
                appendFileName(mimeBodyPart4, tail(this.attachmentNames[i5], NotificationCompat.CATEGORY_ERROR));
                r19[i5].append(tail(this.attachmentFormatters[i5], ""));
                if (r19[i5].length() > 0) {
                    String fileName = mimeBodyPartArr3[i5].getFileName();
                    if (isEmpty(fileName)) {
                        fileName = toString(this.attachmentFormatters[i5]);
                        mimeBodyPartArr3[i5].setFileName(fileName);
                    }
                    setContent(mimeBodyPartArr3[i5], r19[i5], getContentType(fileName));
                } else {
                    setIncompleteCopy(mimeMessage);
                    mimeBodyPartArr3[i5] = mimeBodyPart3;
                }
                r19[i5] = mimeBodyPart3;
            }
        }
        if (sb != null) {
            sb.append(tail(formatter, ""));
            i = 0;
        } else {
            i = 0;
            sb = new StringBuilder(0);
        }
        appendSubject(mimeMessage, tail(this.subjectFormatter, ""));
        String strContentTypeOf = contentTypeOf(sb);
        String strContentTypeOf2 = contentTypeOf(formatter);
        if (strContentTypeOf2 != null) {
            strContentTypeOf = strContentTypeOf2;
        }
        setContent(CreateBodyPart, sb, strContentTypeOf);
        if (CreateBodyPart != mimeMessage) {
            MimeMultipart mimeMultipart = new MimeMultipart();
            mimeMultipart.addBodyPart((BodyPart) CreateBodyPart);
            for (int i6 = i; i6 < length; i6++) {
                MimeBodyPart mimeBodyPart5 = mimeBodyPartArr3[i6];
                if (mimeBodyPart5 != null) {
                    mimeMultipart.addBodyPart(mimeBodyPart5);
                }
            }
            mimeMessage.setContent(mimeMultipart);
        }
        return mimeMessage;
    }

    private void verifySettings(Session session) throws Throwable {
        if (session != null) {
            try {
                Object objPut = session.getProperties().put("verify", "");
                if (!(objPut instanceof String)) {
                    if (objPut != null) {
                        verifySettings0(session, objPut.getClass().toString());
                    }
                } else {
                    String str = (String) objPut;
                    if (hasValue(str)) {
                        verifySettings0(session, str);
                    }
                }
            } catch (LinkageError e) {
                reportLinkageError(e, 4);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:112:0x0237 A[Catch: Exception -> 0x0394, RuntimeException -> 0x039d, TRY_LEAVE, TryCatch #9 {Exception -> 0x0394, blocks: (B:32:0x00d5, B:34:0x00db, B:36:0x00de, B:41:0x00e9, B:43:0x00ec, B:51:0x0112, B:53:0x011b, B:56:0x0125, B:58:0x0150, B:60:0x015c, B:62:0x017c, B:64:0x01b0, B:66:0x01b8, B:68:0x01c6, B:70:0x01cf, B:71:0x01d4, B:128:0x0264, B:130:0x026c, B:132:0x0274, B:134:0x027c, B:135:0x0280, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:76:0x01dc, B:63:0x0197, B:59:0x0157, B:78:0x01e9, B:84:0x01fc, B:88:0x0203, B:90:0x020b, B:126:0x025c, B:91:0x020f, B:110:0x0231, B:112:0x0237, B:114:0x023e, B:116:0x0244, B:118:0x0247, B:119:0x024d, B:121:0x0253, B:123:0x0256, B:101:0x0226, B:107:0x022e, B:44:0x00f8, B:45:0x0102, B:39:0x00e3, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:215:0x00d5 }] */
    /* JADX WARN: Code duplicated, block: B:126:0x025c A[Catch: Exception -> 0x0394, RuntimeException -> 0x039d, TRY_LEAVE, TryCatch #9 {Exception -> 0x0394, blocks: (B:32:0x00d5, B:34:0x00db, B:36:0x00de, B:41:0x00e9, B:43:0x00ec, B:51:0x0112, B:53:0x011b, B:56:0x0125, B:58:0x0150, B:60:0x015c, B:62:0x017c, B:64:0x01b0, B:66:0x01b8, B:68:0x01c6, B:70:0x01cf, B:71:0x01d4, B:128:0x0264, B:130:0x026c, B:132:0x0274, B:134:0x027c, B:135:0x0280, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:76:0x01dc, B:63:0x0197, B:59:0x0157, B:78:0x01e9, B:84:0x01fc, B:88:0x0203, B:90:0x020b, B:126:0x025c, B:91:0x020f, B:110:0x0231, B:112:0x0237, B:114:0x023e, B:116:0x0244, B:118:0x0247, B:119:0x024d, B:121:0x0253, B:123:0x0256, B:101:0x0226, B:107:0x022e, B:44:0x00f8, B:45:0x0102, B:39:0x00e3, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:215:0x00d5 }] */
    /* JADX WARN: Code duplicated, block: B:132:0x0274 A[Catch: IOException -> 0x0284, IOException | RuntimeException -> 0x0286, Exception -> 0x0394, TryCatch #9 {Exception -> 0x0394, blocks: (B:32:0x00d5, B:34:0x00db, B:36:0x00de, B:41:0x00e9, B:43:0x00ec, B:51:0x0112, B:53:0x011b, B:56:0x0125, B:58:0x0150, B:60:0x015c, B:62:0x017c, B:64:0x01b0, B:66:0x01b8, B:68:0x01c6, B:70:0x01cf, B:71:0x01d4, B:128:0x0264, B:130:0x026c, B:132:0x0274, B:134:0x027c, B:135:0x0280, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:76:0x01dc, B:63:0x0197, B:59:0x0157, B:78:0x01e9, B:84:0x01fc, B:88:0x0203, B:90:0x020b, B:126:0x025c, B:91:0x020f, B:110:0x0231, B:112:0x0237, B:114:0x023e, B:116:0x0244, B:118:0x0247, B:119:0x024d, B:121:0x0253, B:123:0x0256, B:101:0x0226, B:107:0x022e, B:44:0x00f8, B:45:0x0102, B:39:0x00e3, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:215:0x00d5 }] */
    /* JADX WARN: Code duplicated, block: B:134:0x027c A[Catch: IOException -> 0x0284, IOException | RuntimeException -> 0x0286, Exception -> 0x0394, TryCatch #9 {Exception -> 0x0394, blocks: (B:32:0x00d5, B:34:0x00db, B:36:0x00de, B:41:0x00e9, B:43:0x00ec, B:51:0x0112, B:53:0x011b, B:56:0x0125, B:58:0x0150, B:60:0x015c, B:62:0x017c, B:64:0x01b0, B:66:0x01b8, B:68:0x01c6, B:70:0x01cf, B:71:0x01d4, B:128:0x0264, B:130:0x026c, B:132:0x0274, B:134:0x027c, B:135:0x0280, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:76:0x01dc, B:63:0x0197, B:59:0x0157, B:78:0x01e9, B:84:0x01fc, B:88:0x0203, B:90:0x020b, B:126:0x025c, B:91:0x020f, B:110:0x0231, B:112:0x0237, B:114:0x023e, B:116:0x0244, B:118:0x0247, B:119:0x024d, B:121:0x0253, B:123:0x0256, B:101:0x0226, B:107:0x022e, B:44:0x00f8, B:45:0x0102, B:39:0x00e3, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:215:0x00d5 }] */
    /* JADX WARN: Code duplicated, block: B:146:0x02af A[Catch: all -> 0x02fa, LOOP:2: B:145:0x02ad->B:146:0x02af, LOOP_END, TryCatch #18 {, blocks: (B:144:0x02a0, B:146:0x02af, B:147:0x02c6), top: B:223:0x02a0, outer: #20 }] */
    /* JADX WARN: Code duplicated, block: B:150:0x02d5 A[Catch: all -> 0x02fd, LOOP:3: B:149:0x02d3->B:150:0x02d5, LOOP_END, TryCatch #20 {all -> 0x02fd, blocks: (B:142:0x0298, B:143:0x029f, B:148:0x02c7, B:150:0x02d5, B:151:0x02e6, B:156:0x02fc, B:144:0x02a0, B:146:0x02af, B:147:0x02c6), top: B:226:0x0298, inners: #18 }] */
    /* JADX WARN: Code duplicated, block: B:164:0x0311 A[Catch: RuntimeException -> 0x0391, Exception -> 0x0394, TryCatch #6 {RuntimeException -> 0x0391, blocks: (B:51:0x0112, B:128:0x0264, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:78:0x01e9, B:114:0x023e, B:119:0x024d, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:210:0x0105 }] */
    /* JADX WARN: Code duplicated, block: B:166:0x0320 A[Catch: RuntimeException -> 0x0391, Exception -> 0x0394, TryCatch #6 {RuntimeException -> 0x0391, blocks: (B:51:0x0112, B:128:0x0264, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:78:0x01e9, B:114:0x023e, B:119:0x024d, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:210:0x0105 }] */
    /* JADX WARN: Code duplicated, block: B:179:0x0366 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:181:0x0370 A[Catch: RuntimeException -> 0x0391, Exception -> 0x0394, TryCatch #6 {RuntimeException -> 0x0391, blocks: (B:51:0x0112, B:128:0x0264, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:78:0x01e9, B:114:0x023e, B:119:0x024d, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:210:0x0105 }] */
    /* JADX WARN: Code duplicated, block: B:183:0x037d A[Catch: RuntimeException -> 0x0391, Exception -> 0x0394, TryCatch #6 {RuntimeException -> 0x0391, blocks: (B:51:0x0112, B:128:0x0264, B:141:0x0292, B:152:0x02f6, B:161:0x0303, B:158:0x02fe, B:159:0x0301, B:162:0x030e, B:164:0x0311, B:166:0x0320, B:167:0x0326, B:169:0x0330, B:171:0x0333, B:172:0x0337, B:174:0x033a, B:176:0x0342, B:177:0x0345, B:178:0x0365, B:180:0x0368, B:181:0x0370, B:182:0x037c, B:183:0x037d, B:184:0x0384, B:140:0x0287, B:78:0x01e9, B:114:0x023e, B:119:0x024d, B:48:0x0105, B:50:0x010f, B:190:0x038d, B:191:0x0390), top: B:210:0x0105 }] */
    /* JADX WARN: Code duplicated, block: B:223:0x02a0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:234:0x026c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private void verifySettings0(Session session, String str) throws Throwable {
        String str2;
        int length;
        String[] strArr;
        int i;
        Object andSetContextClassLoader;
        Transport transport;
        Exception exc;
        String property;
        Throwable th;
        Object andSetContextClassLoader2;
        MimePart[] mimePartArr;
        int i2;
        int i3;
        String localHost;
        Object sender;
        if (!ImagesContract.LOCAL.equals(str) && !"remote".equals(str) && !"limited".equals(str) && !"resolve".equals(str) && !FirebaseAnalytics.Event.LOGIN.equals(str)) {
            reportError("Verify must be 'limited', local', 'resolve', 'login', or 'remote'.", new IllegalArgumentException(str), 4);
            return;
        }
        MimeMessage mimeMessage = new MimeMessage(session);
        if (!"limited".equals(str)) {
            str2 = "Local address is " + InternetAddress.getLocalAddress(session) + '.';
            try {
                Charset.forName(getEncodingName());
            } catch (RuntimeException e) {
                UnsupportedEncodingException unsupportedEncodingException = new UnsupportedEncodingException(e.toString());
                unsupportedEncodingException.initCause(e);
                reportError(str2, unsupportedEncodingException, 5);
            }
        } else {
            str2 = "Skipping local address check.";
        }
        synchronized (this) {
            appendSubject(mimeMessage, head(this.subjectFormatter));
            appendSubject(mimeMessage, tail(this.subjectFormatter, ""));
            length = this.attachmentNames.length;
            strArr = new String[length];
            for (int i4 = 0; i4 < length; i4++) {
                String strHead = head(this.attachmentNames[i4]);
                strArr[i4] = strHead;
                if (strHead.length() == 0) {
                    strArr[i4] = tail(this.attachmentNames[i4], "");
                } else {
                    andSetContextClassLoader = "";
                    strArr[i4] = strArr[i4].concat(tail(this.attachmentNames[i4], ""));
                }
            }
        }
        setIncompleteCopy(mimeMessage);
        envelopeFor(mimeMessage, true);
        saveChangesNoContent(mimeMessage, str2);
        try {
            try {
                Address[] allRecipients = mimeMessage.getAllRecipients();
                if (allRecipients == null) {
                    allRecipients = new InternetAddress[0];
                }
                Address[] addressArr = allRecipients;
                try {
                    Address[] from = addressArr.length != 0 ? addressArr : mimeMessage.getFrom();
                    if (from != null && from.length != 0) {
                        transport = session.getTransport(from[0]);
                        session.getProperty("mail.transport.protocol");
                        Transport transport2 = transport;
                        if ("remote".equals(str) || FirebaseAnalytics.Event.LOGIN.equals(str)) {
                            transport2.connect();
                            Exception exc2 = null;
                            try {
                                try {
                                    andSetContextClassLoader = getLocalHost(transport2);
                                    try {
                                        if ("remote".equals(str)) {
                                            transport2.sendMessage(mimeMessage, addressArr);
                                        }
                                        try {
                                            transport2.close();
                                            exc = null;
                                        } catch (MessagingException e2) {
                                            exc = e2;
                                        }
                                        try {
                                            if ("remote".equals(str)) {
                                                reportUnexpectedSend(mimeMessage, str, null);
                                            } else {
                                                verifyProperties(session, transport2.getURLName().getProtocol());
                                            }
                                        } catch (SendFailedException e3) {
                                            e = e3;
                                            exc2 = exc;
                                            Address[] invalidAddresses = e.getInvalidAddresses();
                                            if (invalidAddresses != null && invalidAddresses.length != 0) {
                                                setErrorContent(mimeMessage, str, e);
                                                reportError(mimeMessage, e, 4);
                                            }
                                            Address[] validSentAddresses = e.getValidSentAddresses();
                                            if (validSentAddresses != null && validSentAddresses.length != 0) {
                                                reportUnexpectedSend(mimeMessage, str, e);
                                            }
                                            exc = exc2;
                                        } catch (MessagingException e4) {
                                            e = e4;
                                            if (!isMissingContent(mimeMessage, e)) {
                                                setErrorContent(mimeMessage, str, e);
                                                reportError(mimeMessage, e, 4);
                                            }
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                        try {
                                            transport2.close();
                                        } catch (MessagingException e5) {
                                            exc2 = e5;
                                        }
                                        try {
                                            throw th;
                                        } catch (MessagingException e6) {
                                            e = e6;
                                            exc = exc2;
                                            if (!isMissingContent(mimeMessage, e)) {
                                                setErrorContent(mimeMessage, str, e);
                                                reportError(mimeMessage, e, 4);
                                            }
                                            if (exc != null) {
                                                setErrorContent(mimeMessage, str, exc);
                                                reportError(mimeMessage, exc, 3);
                                            }
                                            property = andSetContextClassLoader;
                                            if (!"limited".equals(str)) {
                                                try {
                                                    localHost = property;
                                                    if (!"remote".equals(str)) {
                                                        localHost = property;
                                                        if (!FirebaseAnalytics.Event.LOGIN.equals(str)) {
                                                            localHost = getLocalHost(transport2);
                                                        }
                                                    }
                                                    verifyHost(localHost);
                                                } catch (IOException | RuntimeException e7) {
                                                    Exception messagingException = new MessagingException(str2, e7);
                                                    setErrorContent(mimeMessage, str, messagingException);
                                                    reportError(mimeMessage, messagingException, 4);
                                                }
                                                try {
                                                    andSetContextClassLoader2 = getAndSetContextClassLoader(MAILHANDLER_LOADER);
                                                    try {
                                                        Multipart mimeMultipart = new MimeMultipart();
                                                        mimePartArr = new MimeBodyPart[length];
                                                        synchronized (this) {
                                                            String strContentTypeOf = contentTypeOf(getFormatter());
                                                            MimeBodyPart mimeBodyPartCreateBodyPart = createBodyPart();
                                                            for (i2 = 0; i2 < length; i2++) {
                                                                MimePart mimePartCreateBodyPart = createBodyPart(i2);
                                                                mimePartArr[i2] = mimePartCreateBodyPart;
                                                                mimePartCreateBodyPart.setFileName(strArr[i2]);
                                                                strArr[i2] = getContentType(strArr[i2]);
                                                            }
                                                            mimeBodyPartCreateBodyPart.setDescription(str);
                                                            setContent(mimeBodyPartCreateBodyPart, "", strContentTypeOf);
                                                            mimeMultipart.addBodyPart(mimeBodyPartCreateBodyPart);
                                                            for (i3 = 0; i3 < length; i3++) {
                                                                mimePartArr[i3].setDescription(str);
                                                                setContent(mimePartArr[i3], "", strArr[i3]);
                                                            }
                                                            mimeMessage.setContent(mimeMultipart);
                                                            mimeMessage.saveChanges();
                                                            mimeMessage.writeTo(new ByteArrayOutputStream(1024));
                                                            getAndSetContextClassLoader(andSetContextClassLoader2);
                                                        }
                                                    } catch (Throwable th3) {
                                                        getAndSetContextClassLoader(andSetContextClassLoader2);
                                                        throw th3;
                                                    }
                                                } catch (IOException e8) {
                                                    Exception messagingException2 = new MessagingException(str2, e8);
                                                    setErrorContent(mimeMessage, str, messagingException2);
                                                    reportError(mimeMessage, messagingException2, 5);
                                                }
                                            }
                                            if (addressArr.length != 0) {
                                                verifyAddresses(addressArr);
                                                Address[] from2 = mimeMessage.getFrom();
                                                sender = mimeMessage.getSender();
                                                if (sender instanceof InternetAddress) {
                                                    ((InternetAddress) sender).validate();
                                                }
                                                if (mimeMessage.getHeader(HttpHeaders.FROM, ",") == null) {
                                                    if (sender == null) {
                                                        throw new MessagingException(str2, new MessagingException("No from or sender address."));
                                                    }
                                                } else if (sender == null) {
                                                    throw new MessagingException(str2, new MessagingException("No from or sender address."));
                                                }
                                                verifyAddresses(mimeMessage.getReplyTo());
                                                return;
                                            }
                                            throw new MessagingException("No recipient addresses.");
                                        }
                                    }
                                } catch (Throwable th4) {
                                    th = th4;
                                    andSetContextClassLoader = null;
                                }
                            } catch (SendFailedException e9) {
                                e = e9;
                            }
                            if (exc != null) {
                                setErrorContent(mimeMessage, str, exc);
                                reportError(mimeMessage, exc, 3);
                            }
                            property = andSetContextClassLoader;
                        } else {
                            String protocol = transport2.getURLName().getProtocol();
                            verifyProperties(session, protocol);
                            String property2 = session.getProperty("mail." + protocol + ".host");
                            if (isEmpty(property2)) {
                                property2 = session.getProperty("mail.host");
                            } else {
                                session.getProperty("mail.host");
                            }
                            String property3 = session.getProperty("mail." + protocol + ".localhost");
                            if (isEmpty(property3)) {
                                property = session.getProperty("mail." + protocol + ".localaddress");
                            } else {
                                session.getProperty("mail." + protocol + ".localaddress");
                                property = property3;
                            }
                            if ("resolve".equals(str)) {
                                try {
                                    String host = transport2.getURLName().getHost();
                                    if (!isEmpty(host)) {
                                        verifyHost(host);
                                        if (!host.equalsIgnoreCase(property2)) {
                                            verifyHost(property2);
                                        }
                                    } else {
                                        verifyHost(property2);
                                    }
                                } catch (IOException | RuntimeException e10) {
                                    Exception messagingException3 = new MessagingException(str2, e10);
                                    setErrorContent(mimeMessage, str, messagingException3);
                                    reportError(mimeMessage, messagingException3, 4);
                                }
                            }
                        }
                        if (!"limited".equals(str)) {
                            localHost = property;
                            if (!"remote".equals(str)) {
                                localHost = property;
                                if (!FirebaseAnalytics.Event.LOGIN.equals(str)) {
                                    localHost = getLocalHost(transport2);
                                }
                            }
                            verifyHost(localHost);
                            andSetContextClassLoader2 = getAndSetContextClassLoader(MAILHANDLER_LOADER);
                            Multipart mimeMultipart2 = new MimeMultipart();
                            mimePartArr = new MimeBodyPart[length];
                            synchronized (this) {
                                String strContentTypeOf2 = contentTypeOf(getFormatter());
                                MimeBodyPart mimeBodyPartCreateBodyPart2 = createBodyPart();
                                while (i2 < length) {
                                    MimePart mimePartCreateBodyPart2 = createBodyPart(i2);
                                    mimePartArr[i2] = mimePartCreateBodyPart2;
                                    mimePartCreateBodyPart2.setFileName(strArr[i2]);
                                    strArr[i2] = getContentType(strArr[i2]);
                                }
                            }
                            mimeBodyPartCreateBodyPart2.setDescription(str);
                            setContent(mimeBodyPartCreateBodyPart2, "", strContentTypeOf2);
                            mimeMultipart2.addBodyPart(mimeBodyPartCreateBodyPart2);
                            while (i3 < length) {
                                mimePartArr[i3].setDescription(str);
                                setContent(mimePartArr[i3], "", strArr[i3]);
                            }
                            mimeMessage.setContent(mimeMultipart2);
                            mimeMessage.saveChanges();
                            mimeMessage.writeTo(new ByteArrayOutputStream(1024));
                            getAndSetContextClassLoader(andSetContextClassLoader2);
                        }
                        if (addressArr.length != 0) {
                            verifyAddresses(addressArr);
                            Address[] from3 = mimeMessage.getFrom();
                            sender = mimeMessage.getSender();
                            if (sender instanceof InternetAddress) {
                                ((InternetAddress) sender).validate();
                            }
                            if (mimeMessage.getHeader(HttpHeaders.FROM, ",") == null && from3.length != 0) {
                                verifyAddresses(from3);
                                for (Address address : from3) {
                                    if (address.equals(sender)) {
                                        throw new MessagingException(str2, new MessagingException("Sender address '" + sender + "' equals from address."));
                                    }
                                }
                            } else if (sender == null) {
                                throw new MessagingException(str2, new MessagingException("No from or sender address."));
                            }
                            verifyAddresses(mimeMessage.getReplyTo());
                            return;
                        }
                        throw new MessagingException("No recipient addresses.");
                    }
                    Exception messagingException4 = new MessagingException("No recipient or from address.");
                    reportError(str2, messagingException4, 4);
                    throw messagingException4;
                } catch (MessagingException e11) {
                    try {
                        andSetContextClassLoader = getAndSetContextClassLoader(MAILHANDLER_LOADER);
                        try {
                            try {
                                transport = session.getTransport();
                                getAndSetContextClassLoader(andSetContextClassLoader);
                            } catch (Throwable th5) {
                                getAndSetContextClassLoader(andSetContextClassLoader);
                                throw th5;
                            }
                        } catch (MessagingException e12) {
                            throw attach(e11, e12);
                        }
                    } catch (RuntimeException e13) {
                        e = e13;
                        i = 4;
                        setErrorContent(mimeMessage, str, e);
                        reportError(mimeMessage, e, i);
                    }
                }
            } catch (Exception e14) {
                setErrorContent(mimeMessage, str, e14);
                reportError(mimeMessage, e14, 4);
            }
        } catch (RuntimeException e15) {
            e = e15;
            i = 4;
        }
    }

    private void saveChangesNoContent(Message message, String str) {
        if (message != null) {
            try {
                try {
                    message.saveChanges();
                } catch (NullPointerException e) {
                    try {
                        if (message.getHeader("Content-Transfer-Encoding") == null) {
                            message.setHeader("Content-Transfer-Encoding", "base64");
                            message.saveChanges();
                            return;
                        }
                        throw e;
                    } catch (RuntimeException | MessagingException e2) {
                        if (e2 != e) {
                            e2.addSuppressed(e);
                        }
                        throw e2;
                    }
                }
            } catch (RuntimeException | MessagingException e3) {
                reportError(str, e3, 5);
            }
        }
    }

    private static void verifyProperties(Session session, String str) {
        session.getProperty("mail.from");
        session.getProperty("mail." + str + ".from");
        session.getProperty("mail.dsn.ret");
        session.getProperty("mail." + str + ".dsn.ret");
        session.getProperty("mail.dsn.notify");
        session.getProperty("mail." + str + ".dsn.notify");
        session.getProperty("mail." + str + ".port");
        session.getProperty("mail.user");
        session.getProperty("mail." + str + ".user");
        session.getProperty("mail." + str + ".localport");
    }

    private static InetAddress verifyHost(String str) throws IOException {
        InetAddress byName;
        if (isEmpty(str)) {
            byName = InetAddress.getLocalHost();
        } else {
            byName = InetAddress.getByName(str);
        }
        if (byName.getCanonicalHostName().length() != 0) {
            return byName;
        }
        throw new UnknownHostException();
    }

    private static void verifyAddresses(Address[] addressArr) throws AddressException {
        if (addressArr != null) {
            for (Address address : addressArr) {
                if (address instanceof InternetAddress) {
                    ((InternetAddress) address).validate();
                }
            }
        }
    }

    private void reportUnexpectedSend(MimeMessage mimeMessage, String str, Exception exc) {
        Exception messagingException = new MessagingException("An empty message was sent.", exc);
        setErrorContent(mimeMessage, str, messagingException);
        reportError(mimeMessage, messagingException, 4);
    }

    private void setErrorContent(MimeMessage mimeMessage, String str, Throwable th) {
        MimeBodyPart mimeBodyPartCreateBodyPart;
        String strDescriptionFrom;
        String classId;
        String name;
        try {
            synchronized (this) {
                mimeBodyPartCreateBodyPart = createBodyPart();
                strDescriptionFrom = descriptionFrom(this.comparator, this.pushLevel, this.pushFilter);
                classId = getClassId(this.subjectFormatter);
            }
            StringBuilder sb = new StringBuilder("Formatted using ");
            if (th == null) {
                name = Throwable.class.getName();
            } else {
                name = th.getClass().getName();
            }
            sb.append(name);
            sb.append(", filtered with ");
            sb.append(str);
            sb.append(", and named by ");
            sb.append(classId);
            sb.append('.');
            mimeBodyPartCreateBodyPart.setDescription(sb.toString());
            setContent(mimeBodyPartCreateBodyPart, toMsgString(th), HTTP.PLAIN_TEXT_TYPE);
            MimeMultipart mimeMultipart = new MimeMultipart();
            mimeMultipart.addBodyPart(mimeBodyPartCreateBodyPart);
            mimeMessage.setContent(mimeMultipart);
            mimeMessage.setDescription(strDescriptionFrom);
            setAcceptLang(mimeMessage);
            mimeMessage.saveChanges();
        } catch (RuntimeException | MessagingException e) {
            reportError("Unable to create body.", e, 4);
        }
    }

    private Session updateSession() {
        if (this.mailProps.getProperty("verify") != null) {
            return initSession();
        }
        this.session = null;
        return null;
    }

    private Session initSession() {
        Session session = Session.getInstance(new LogManagerProperties(this.mailProps, getClass().getName()), this.auth);
        this.session = session;
        return session;
    }

    private void envelopeFor(Message message, boolean z) {
        setAcceptLang(message);
        setFrom(message);
        if (!setRecipient(message, "mail.to", Message.RecipientType.TO)) {
            setDefaultRecipient(message, Message.RecipientType.TO);
        }
        setRecipient(message, "mail.cc", Message.RecipientType.CC);
        setRecipient(message, "mail.bcc", Message.RecipientType.BCC);
        setReplyTo(message);
        setSender(message);
        setMailer(message);
        setAutoSubmitted(message);
        if (z) {
            setPriority(message);
        }
        try {
            message.setSentDate(new Date());
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private MimeBodyPart createBodyPart() throws MessagingException {
        MimeBodyPart mimeBodyPart = new MimeBodyPart();
        mimeBodyPart.setDisposition(Part.INLINE);
        mimeBodyPart.setDescription(descriptionFrom(getFormatter(), getFilter(), this.subjectFormatter));
        setAcceptLang(mimeBodyPart);
        return mimeBodyPart;
    }

    private MimeBodyPart createBodyPart(int i) throws MessagingException {
        MimeBodyPart mimeBodyPart = new MimeBodyPart();
        mimeBodyPart.setDisposition(Part.ATTACHMENT);
        mimeBodyPart.setDescription(descriptionFrom(this.attachmentFormatters[i], this.attachmentFilters[i], this.attachmentNames[i]));
        setAcceptLang(mimeBodyPart);
        return mimeBodyPart;
    }

    private String descriptionFrom(Comparator<?> comparator, Level level, Filter filter) {
        StringBuilder sb = new StringBuilder("Sorted using ");
        sb.append(comparator == null ? "no comparator" : comparator.getClass().getName());
        sb.append(", pushed when ");
        sb.append(level.getName());
        sb.append(", and ");
        sb.append(filter == null ? "no push filter" : filter.getClass().getName());
        sb.append('.');
        return sb.toString();
    }

    private String descriptionFrom(Formatter formatter, Filter filter, Formatter formatter2) {
        StringBuilder sb = new StringBuilder("Formatted using ");
        sb.append(getClassId(formatter));
        sb.append(", filtered with ");
        sb.append(filter == null ? "no filter" : filter.getClass().getName());
        sb.append(", and named by ");
        sb.append(getClassId(formatter2));
        sb.append('.');
        return sb.toString();
    }

    private String getClassId(Formatter formatter) {
        if (formatter instanceof TailNameFormatter) {
            return String.class.getName();
        }
        return formatter.getClass().getName();
    }

    private String toString(Formatter formatter) {
        String string = formatter.toString();
        return !isEmpty(string) ? string : getClassId(formatter);
    }

    private void appendFileName(Part part, String str) {
        if (str != null) {
            if (str.length() > 0) {
                appendFileName0(part, str);
                return;
            }
            return;
        }
        reportNullError(5);
    }

    private void appendFileName0(Part part, String str) {
        try {
            String strReplaceAll = str.replaceAll("[\\x00-\\x1F\\x7F]+", "");
            String fileName = part.getFileName();
            if (fileName != null) {
                strReplaceAll = fileName.concat(strReplaceAll);
            }
            part.setFileName(strReplaceAll);
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void appendSubject(Message message, String str) {
        if (str != null) {
            if (str.length() > 0) {
                appendSubject0(message, str);
                return;
            }
            return;
        }
        reportNullError(5);
    }

    private void appendSubject0(Message message, String str) {
        try {
            String strReplaceAll = str.replaceAll("[\\x00-\\x1F\\x7F]+", "");
            String encodingName = getEncodingName();
            String subject = message.getSubject();
            MimeMessage mimeMessage = (MimeMessage) message;
            if (subject != null) {
                strReplaceAll = subject.concat(strReplaceAll);
            }
            mimeMessage.setSubject(strReplaceAll, MimeUtility.mimeCharset(encodingName));
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private Locale localeFor(LogRecord logRecord) {
        ResourceBundle resourceBundle = logRecord.getResourceBundle();
        if (resourceBundle == null) {
            return null;
        }
        Locale locale = resourceBundle.getLocale();
        return (locale == null || isEmpty(locale.getLanguage())) ? Locale.getDefault() : locale;
    }

    private void appendContentLang(MimePart mimePart, Locale locale) {
        int length;
        String strConcat;
        try {
            String languageTag = LogManagerProperties.toLanguageTag(locale);
            if (languageTag.length() != 0) {
                String header = mimePart.getHeader(HttpHeaders.CONTENT_LANGUAGE, null);
                if (isEmpty(header)) {
                    mimePart.setHeader(HttpHeaders.CONTENT_LANGUAGE, languageTag);
                    return;
                }
                if (header.equalsIgnoreCase(languageTag)) {
                    return;
                }
                String strConcat2 = ",".concat(languageTag);
                int iIndexOf = 0;
                do {
                    iIndexOf = header.indexOf(strConcat2, iIndexOf);
                    if (iIndexOf <= -1 || (iIndexOf = iIndexOf + strConcat2.length()) == header.length()) {
                        break;
                    }
                } while (header.charAt(iIndexOf) != ',');
                if (iIndexOf < 0) {
                    int iLastIndexOf = header.lastIndexOf("\r\n\t");
                    if (iLastIndexOf < 0) {
                        length = header.length() + 20;
                    } else {
                        length = (header.length() - iLastIndexOf) + 8;
                    }
                    if (length + strConcat2.length() > 76) {
                        strConcat = header.concat("\r\n\t".concat(strConcat2));
                    } else {
                        strConcat = header.concat(strConcat2);
                    }
                    mimePart.setHeader(HttpHeaders.CONTENT_LANGUAGE, strConcat);
                }
            }
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void setAcceptLang(Part part) {
        try {
            String languageTag = LogManagerProperties.toLanguageTag(Locale.getDefault());
            if (languageTag.length() != 0) {
                part.setHeader(HttpHeaders.ACCEPT_LANGUAGE, languageTag);
            }
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void reportFilterError(LogRecord logRecord) {
        Formatter formatterCreateSimpleFormatter = createSimpleFormatter();
        reportError("Log record " + logRecord.getSequenceNumber() + " was filtered from all message parts.  " + head(formatterCreateSimpleFormatter) + format(formatterCreateSimpleFormatter, logRecord) + tail(formatterCreateSimpleFormatter, ""), new IllegalArgumentException(getFilter() + ", " + Arrays.asList(readOnlyAttachmentFilters())), 5);
    }

    private void reportNonSymmetric(Object obj, Object obj2) {
        reportError("Non symmetric equals implementation.", new IllegalArgumentException(obj.getClass().getName() + " is not equal to " + obj2.getClass().getName()), 4);
    }

    private void reportNonDiscriminating(Object obj, Object obj2) {
        reportError("Non discriminating equals implementation.", new IllegalArgumentException(obj.getClass().getName() + " should not be equal to " + obj2.getClass().getName()), 4);
    }

    private void reportNullError(int i) {
        reportError(AbstractJsonLexerKt.NULL, new NullPointerException(), i);
    }

    private String head(Formatter formatter) {
        try {
            return formatter.getHead(this);
        } catch (RuntimeException e) {
            reportError(e.getMessage(), e, 5);
            return "";
        }
    }

    private String format(Formatter formatter, LogRecord logRecord) {
        try {
            return formatter.format(logRecord);
        } catch (RuntimeException e) {
            reportError(e.getMessage(), e, 5);
            return "";
        }
    }

    private String tail(Formatter formatter, String str) {
        try {
            return formatter.getTail(this);
        } catch (RuntimeException e) {
            reportError(e.getMessage(), e, 5);
            return str;
        }
    }

    private void setMailer(Message message) {
        String strReplaceAll;
        String strFold;
        try {
            Class<?> cls = getClass();
            if (cls == MailHandler.class) {
                strFold = MailHandler.class.getName();
            } else {
                try {
                    strReplaceAll = MimeUtility.encodeText(cls.getName());
                } catch (UnsupportedEncodingException e) {
                    reportError(e.getMessage(), e, 5);
                    strReplaceAll = cls.getName().replaceAll("[^\\x00-\\x7F]", "\u001a");
                }
                strFold = MimeUtility.fold(10, MailHandler.class.getName() + " using the " + strReplaceAll + " extension.");
            }
            message.setHeader("X-Mailer", strFold);
        } catch (MessagingException e2) {
            reportError(e2.getMessage(), e2, 5);
        }
    }

    private void setPriority(Message message) {
        try {
            message.setHeader("Importance", "High");
            message.setHeader("Priority", "urgent");
            message.setHeader("X-Priority", RequestStatus.SUCCESS);
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void setIncompleteCopy(Message message) {
        try {
            message.setHeader("Incomplete-Copy", "");
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void setAutoSubmitted(Message message) {
        if (allowRestrictedHeaders()) {
            try {
                message.setHeader("auto-submitted", "auto-generated");
            } catch (MessagingException e) {
                reportError(e.getMessage(), e, 5);
            }
        }
    }

    private void setFrom(Message message) {
        String property = getSession(message).getProperty("mail.from");
        if (property != null) {
            try {
                InternetAddress[] internetAddressArr = InternetAddress.parse(property, false);
                if (internetAddressArr.length > 0) {
                    if (internetAddressArr.length == 1) {
                        message.setFrom(internetAddressArr[0]);
                        return;
                    } else {
                        message.addFrom(internetAddressArr);
                        return;
                    }
                }
                return;
            } catch (MessagingException e) {
                reportError(e.getMessage(), e, 5);
                setDefaultFrom(message);
                return;
            }
        }
        setDefaultFrom(message);
    }

    private void setDefaultFrom(Message message) {
        try {
            message.setFrom();
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void setDefaultRecipient(Message message, Message.RecipientType recipientType) {
        try {
            InternetAddress localAddress = InternetAddress.getLocalAddress(getSession(message));
            if (localAddress != null) {
                message.setRecipient(recipientType, localAddress);
                return;
            }
            MimeMessage mimeMessage = new MimeMessage(getSession(message));
            mimeMessage.setFrom();
            Address[] from = mimeMessage.getFrom();
            if (from.length > 0) {
                message.setRecipients(recipientType, from);
                return;
            }
            throw new MessagingException("No local address.");
        } catch (RuntimeException | MessagingException e) {
            reportError("Unable to compute a default recipient.", e, 5);
        }
    }

    private void setReplyTo(Message message) {
        String property = getSession(message).getProperty("mail.reply.to");
        if (isEmpty(property)) {
            return;
        }
        try {
            InternetAddress[] internetAddressArr = InternetAddress.parse(property, false);
            if (internetAddressArr.length > 0) {
                message.setReplyTo(internetAddressArr);
            }
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private void setSender(Message message) {
        String property = getSession(message).getProperty("mail.sender");
        if (isEmpty(property)) {
            return;
        }
        try {
            Address[] addressArr = InternetAddress.parse(property, false);
            if (addressArr.length > 0) {
                ((MimeMessage) message).setSender(addressArr[0]);
                if (addressArr.length > 1) {
                    reportError("Ignoring other senders.", tooManyAddresses(addressArr, 1), 5);
                }
            }
        } catch (MessagingException e) {
            reportError(e.getMessage(), e, 5);
        }
    }

    private AddressException tooManyAddresses(Address[] addressArr, int i) {
        return new AddressException(Arrays.asList(addressArr).subList(i, addressArr.length).toString());
    }

    private boolean setRecipient(Message message, String str, Message.RecipientType recipientType) {
        String property = getSession(message).getProperty(str);
        boolean z = property != null;
        if (!isEmpty(property)) {
            try {
                InternetAddress[] internetAddressArr = InternetAddress.parse(property, false);
                if (internetAddressArr.length > 0) {
                    message.setRecipients(recipientType, internetAddressArr);
                    return z;
                }
            } catch (MessagingException e) {
                reportError(e.getMessage(), e, 5);
            }
        }
        return z;
    }

    private String toRawString(Message message) throws MessagingException, IOException {
        if (message == null) {
            return null;
        }
        Object andSetContextClassLoader = getAndSetContextClassLoader(MAILHANDLER_LOADER);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.max(message.getSize() + 1024, 1024));
            message.writeTo(byteArrayOutputStream);
            return byteArrayOutputStream.toString("UTF-8");
        } finally {
            getAndSetContextClassLoader(andSetContextClassLoader);
        }
    }

    private String toMsgString(Throwable th) {
        if (th == null) {
            return AbstractJsonLexerKt.NULL;
        }
        String encodingName = getEncodingName();
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(1024);
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(byteArrayOutputStream, encodingName);
            try {
                PrintWriter printWriter = new PrintWriter(outputStreamWriter);
                try {
                    printWriter.println(th.getMessage());
                    th.printStackTrace(printWriter);
                    printWriter.flush();
                    printWriter.close();
                    outputStreamWriter.close();
                    return byteArrayOutputStream.toString(encodingName);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        try {
                            printWriter.close();
                        } catch (Throwable th4) {
                            th2.addSuppressed(th4);
                        }
                        throw th3;
                    }
                }
            } catch (Throwable th5) {
                try {
                    throw th5;
                } catch (Throwable th6) {
                    try {
                        outputStreamWriter.close();
                    } catch (Throwable th7) {
                        th5.addSuppressed(th7);
                    }
                    throw th6;
                }
            }
        } catch (RuntimeException e) {
            return th.toString() + TokenParser.SP + e.toString();
        } catch (Exception e2) {
            return th.toString() + TokenParser.SP + e2.toString();
        }
    }

    private Object getAndSetContextClassLoader(Object obj) {
        PrivilegedAction getAndSetContext;
        if (obj != GetAndSetContext.NOT_MODIFIED) {
            try {
                if (obj instanceof PrivilegedAction) {
                    getAndSetContext = (PrivilegedAction) obj;
                } else {
                    getAndSetContext = new GetAndSetContext(obj);
                }
                return AccessController.doPrivileged(getAndSetContext);
            } catch (SecurityException unused) {
            }
        }
        return GetAndSetContext.NOT_MODIFIED;
    }

    private static RuntimeException attachmentMismatch(String str) {
        return new IndexOutOfBoundsException(str);
    }

    private static RuntimeException attachmentMismatch(int i, int i2) {
        return attachmentMismatch("Attachments mismatched, expected " + i + " but given " + i2 + '.');
    }

    private static MessagingException attach(MessagingException messagingException, Exception exc) {
        if (exc != null && !messagingException.setNextException(exc)) {
            if (exc instanceof MessagingException) {
                MessagingException messagingException2 = (MessagingException) exc;
                if (messagingException2.setNextException(messagingException)) {
                    return messagingException2;
                }
            }
            if (exc != messagingException) {
                messagingException.addSuppressed(exc);
            }
        }
        return messagingException;
    }

    private String getLocalHost(Service service) {
        try {
            return LogManagerProperties.getLocalHost(service);
        } catch (Exception e) {
            reportError(service.toString(), e, 4);
            return null;
        } catch (LinkageError | NoSuchMethodException | SecurityException unused) {
            return null;
        }
    }

    private Session getSession(Message message) {
        message.getClass();
        return new MessageContext(message).getSession();
    }

    private boolean allowRestrictedHeaders() {
        return LogManagerProperties.hasLogManager();
    }

    private static String atIndexMsg(int i) {
        return "At index: " + i + '.';
    }

    private static final class DefaultAuthenticator extends Authenticator {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final String pass;

        static Authenticator of(String str) {
            return new DefaultAuthenticator(str);
        }

        private DefaultAuthenticator(String str) {
            this.pass = str;
        }

        @Override // javax.mail.Authenticator
        protected final PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(getDefaultUserName(), this.pass);
        }
    }

    private static final class GetAndSetContext implements PrivilegedAction<Object> {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        public static final Object NOT_MODIFIED = GetAndSetContext.class;
        private final Object source;

        GetAndSetContext(Object obj) {
            this.source = obj;
        }

        @Override // java.security.PrivilegedAction
        public final Object run() {
            ClassLoader classLoader;
            Thread threadCurrentThread = Thread.currentThread();
            ClassLoader contextClassLoader = threadCurrentThread.getContextClassLoader();
            Object obj = this.source;
            if (obj == null) {
                classLoader = null;
            } else if (obj instanceof ClassLoader) {
                classLoader = (ClassLoader) obj;
            } else if (obj instanceof Class) {
                classLoader = ((Class) obj).getClassLoader();
            } else if (obj instanceof Thread) {
                classLoader = ((Thread) obj).getContextClassLoader();
            } else {
                classLoader = obj.getClass().getClassLoader();
            }
            if (contextClassLoader != classLoader) {
                threadCurrentThread.setContextClassLoader(classLoader);
                return contextClassLoader;
            }
            return NOT_MODIFIED;
        }
    }

    private static final class TailNameFormatter extends Formatter {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final String name;

        static Formatter of(String str) {
            return new TailNameFormatter(str);
        }

        private TailNameFormatter(String str) {
            this.name = str;
        }

        @Override // java.util.logging.Formatter
        public final String format(LogRecord logRecord) {
            return "";
        }

        @Override // java.util.logging.Formatter
        public final String getTail(Handler handler) {
            return this.name;
        }

        public final boolean equals(Object obj) {
            if (obj instanceof TailNameFormatter) {
                return this.name.equals(((TailNameFormatter) obj).name);
            }
            return false;
        }

        public final int hashCode() {
            return getClass().hashCode() + this.name.hashCode();
        }

        public final String toString() {
            return this.name;
        }
    }
}
