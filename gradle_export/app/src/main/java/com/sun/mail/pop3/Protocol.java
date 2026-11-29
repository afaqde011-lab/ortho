package com.sun.mail.pop3;

import com.facebook.internal.AnalyticsEvents;
import com.sun.mail.util.LineInputStream;
import com.sun.mail.util.MailLogger;
import com.sun.mail.util.PropUtil;
import com.sun.mail.util.SharedByteArrayOutputStream;
import com.sun.mail.util.SocketFetcher;
import com.sun.mail.util.TraceInputStream;
import com.sun.mail.util.TraceOutputStream;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.UnsupportedEncodingException;
import java.net.Socket;
import java.net.SocketException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Properties;
import java.util.StringTokenizer;
import java.util.logging.Level;
import javax.net.ssl.SSLSocket;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;

/* JADX INFO: loaded from: classes5.dex */
class Protocol {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final String CRLF = "\r\n";
    private static final int POP3_PORT = 110;
    private static final int SLOP = 128;
    private static char[] digits = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    private String apopChallenge;
    private Map<String, String> capabilities = null;
    private String host;
    private BufferedReader input;
    private MailLogger logger;
    private boolean noauthdebug;
    private PrintWriter output;
    private boolean pipelining;
    private String prefix;
    private Properties props;
    private Socket socket;
    private TraceInputStream traceInput;
    private MailLogger traceLogger;
    private TraceOutputStream traceOutput;
    private boolean traceSuspended;

    private void batchCommandContinue(String str) {
    }

    private void batchCommandEnd() {
    }

    private void batchCommandStart(String str) {
    }

    private void multilineCommandEnd() {
    }

    private void multilineCommandStart(String str) {
    }

    private void simpleCommandEnd() {
    }

    private void simpleCommandStart(String str) {
    }

    Protocol(String str, int i, MailLogger mailLogger, Properties properties, String str2, boolean z) throws IOException {
        this.apopChallenge = null;
        boolean z2 = true;
        this.noauthdebug = true;
        this.host = str;
        this.props = properties;
        this.prefix = str2;
        this.logger = mailLogger;
        this.traceLogger = mailLogger.getSubLogger("protocol", null);
        this.noauthdebug = !PropUtil.getBooleanProperty(properties, "mail.debug.auth", false);
        boolean boolProp = getBoolProp(properties, str2 + ".apop.enable");
        boolean boolProp2 = getBoolProp(properties, str2 + ".disablecapa");
        i = i == -1 ? 110 : i;
        try {
            if (mailLogger.isLoggable(Level.FINE)) {
                mailLogger.fine("connecting to host \"" + str + "\", port " + i + ", isSSL " + z);
            }
            this.socket = SocketFetcher.getSocket(str, i, properties, str2, z);
            initStreams();
            Response responseSimpleCommand = simpleCommand(null);
            if (!responseSimpleCommand.ok) {
                throw cleanupAndThrow(this.socket, new IOException("Connect failed"));
            }
            if (boolProp && responseSimpleCommand.data != null) {
                int iIndexOf = responseSimpleCommand.data.indexOf(60);
                int iIndexOf2 = responseSimpleCommand.data.indexOf(62, iIndexOf);
                if (iIndexOf != -1 && iIndexOf2 != -1) {
                    this.apopChallenge = responseSimpleCommand.data.substring(iIndexOf, iIndexOf2 + 1);
                }
                mailLogger.log(Level.FINE, "APOP challenge: {0}", this.apopChallenge);
            }
            if (!boolProp2) {
                setCapabilities(capa());
            }
            if (!hasCapability("PIPELINING")) {
                if (!PropUtil.getBooleanProperty(properties, str2 + ".pipelining", false)) {
                    z2 = false;
                }
            }
            this.pipelining = z2;
            if (z2) {
                mailLogger.config("PIPELINING enabled");
            }
        } catch (IOException e) {
            throw cleanupAndThrow(this.socket, e);
        }
    }

    private static IOException cleanupAndThrow(Socket socket, IOException iOException) {
        try {
            socket.close();
            return iOException;
        } catch (Throwable th) {
            if (isRecoverable(th)) {
                iOException.addSuppressed(th);
                return iOException;
            }
            th.addSuppressed(iOException);
            if (th instanceof Error) {
                throw ((Error) th);
            }
            if (th instanceof RuntimeException) {
                throw ((RuntimeException) th);
            }
            throw new RuntimeException("unexpected exception", th);
        }
    }

    private static boolean isRecoverable(Throwable th) {
        return (th instanceof Exception) || (th instanceof LinkageError);
    }

    private final synchronized boolean getBoolProp(Properties properties, String str) {
        boolean booleanProperty;
        booleanProperty = PropUtil.getBooleanProperty(properties, str, false);
        if (this.logger.isLoggable(Level.CONFIG)) {
            this.logger.config(str + ": " + booleanProperty);
        }
        return booleanProperty;
    }

    private void initStreams() throws IOException {
        boolean booleanProperty = PropUtil.getBooleanProperty(this.props, "mail.debug.quote", false);
        TraceInputStream traceInputStream = new TraceInputStream(this.socket.getInputStream(), this.traceLogger);
        this.traceInput = traceInputStream;
        traceInputStream.setQuote(booleanProperty);
        TraceOutputStream traceOutputStream = new TraceOutputStream(this.socket.getOutputStream(), this.traceLogger);
        this.traceOutput = traceOutputStream;
        traceOutputStream.setQuote(booleanProperty);
        this.input = new BufferedReader(new InputStreamReader(this.traceInput, "iso-8859-1"));
        this.output = new PrintWriter(new BufferedWriter(new OutputStreamWriter(this.traceOutput, "iso-8859-1")));
    }

    protected void finalize() throws Throwable {
        try {
            if (this.socket != null) {
                quit();
            }
        } finally {
            super.finalize();
        }
    }

    synchronized void setCapabilities(InputStream inputStream) {
        BufferedReader bufferedReader = null;
        if (inputStream == null) {
            this.capabilities = null;
            return;
        }
        this.capabilities = new HashMap(10);
        try {
            bufferedReader = new BufferedReader(new InputStreamReader(inputStream, "us-ascii"));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    int iIndexOf = line.indexOf(32);
                    this.capabilities.put((iIndexOf > 0 ? line.substring(0, iIndexOf) : line).toUpperCase(Locale.ENGLISH), line);
                } catch (IOException unused) {
                } catch (Throwable th) {
                    try {
                        inputStream.close();
                    } catch (IOException unused2) {
                    }
                    throw th;
                }
            }
        } catch (UnsupportedEncodingException unused3) {
        }
        inputStream.close();
        try {
            inputStream.close();
        } catch (IOException unused4) {
        }
    }

    synchronized boolean hasCapability(String str) {
        Map<String, String> map;
        map = this.capabilities;
        return map != null && map.containsKey(str.toUpperCase(Locale.ENGLISH));
    }

    synchronized Map<String, String> getCapabilities() {
        return this.capabilities;
    }

    synchronized String login(String str, String str2) throws IOException {
        Response responseSimpleCommand;
        boolean z = this.pipelining && (this.socket instanceof SSLSocket);
        try {
            if (this.noauthdebug && isTracing()) {
                this.logger.fine("authentication command trace suppressed");
                suspendTracing();
            }
            String digest = this.apopChallenge != null ? getDigest(str2) : null;
            if (this.apopChallenge != null && digest != null) {
                responseSimpleCommand = simpleCommand("APOP " + str + " " + digest);
            } else if (z) {
                String str3 = "USER " + str;
                batchCommandStart(str3);
                issueCommand(str3);
                String str4 = "PASS " + str2;
                batchCommandContinue(str4);
                issueCommand(str4);
                Response response = readResponse();
                if (!response.ok) {
                    String str5 = response.data != null ? response.data : "USER command failed";
                    readResponse();
                    batchCommandEnd();
                    resumeTracing();
                    return str5;
                }
                responseSimpleCommand = readResponse();
                batchCommandEnd();
            } else {
                Response responseSimpleCommand2 = simpleCommand("USER " + str);
                if (!responseSimpleCommand2.ok) {
                    String str6 = responseSimpleCommand2.data != null ? responseSimpleCommand2.data : "USER command failed";
                    resumeTracing();
                    return str6;
                }
                responseSimpleCommand = simpleCommand("PASS " + str2);
            }
            if (this.noauthdebug && isTracing()) {
                this.logger.log(Level.FINE, "authentication command {0}", responseSimpleCommand.ok ? AnalyticsEvents.PARAMETER_SHARE_OUTCOME_SUCCEEDED : "failed");
            }
            if (responseSimpleCommand.ok) {
                resumeTracing();
                return null;
            }
            String str7 = responseSimpleCommand.data != null ? responseSimpleCommand.data : "login failed";
            resumeTracing();
            return str7;
        } catch (Throwable th) {
            resumeTracing();
            throw th;
        }
    }

    private String getDigest(String str) {
        try {
            return toHex(MessageDigest.getInstance(MessageDigestAlgorithms.MD5).digest((this.apopChallenge + str).getBytes("iso-8859-1")));
        } catch (UnsupportedEncodingException | NoSuchAlgorithmException unused) {
            return null;
        }
    }

    private static String toHex(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        int i = 0;
        for (byte b : bArr) {
            int i2 = i + 1;
            char[] cArr2 = digits;
            cArr[i] = cArr2[(b & 255) >> 4];
            i += 2;
            cArr[i2] = cArr2[b & 15];
        }
        return new String(cArr);
    }

    synchronized boolean quit() throws IOException {
        boolean z;
        try {
            z = simpleCommand("QUIT").ok;
            close();
        } catch (Throwable th) {
            close();
            throw th;
        }
        return z;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void close() {
        try {
            this.socket.close();
        } catch (IOException unused) {
        } finally {
            this.socket = null;
            this.input = null;
            this.output = null;
        }
    }

    synchronized Status stat() throws IOException {
        Status status;
        Response responseSimpleCommand = simpleCommand("STAT");
        status = new Status();
        if (!responseSimpleCommand.ok) {
            throw new IOException("STAT command failed: " + responseSimpleCommand.data);
        }
        if (responseSimpleCommand.data != null) {
            try {
                StringTokenizer stringTokenizer = new StringTokenizer(responseSimpleCommand.data);
                status.total = Integer.parseInt(stringTokenizer.nextToken());
                status.size = Integer.parseInt(stringTokenizer.nextToken());
            } catch (RuntimeException unused) {
            }
        }
        return status;
    }

    synchronized int list(int i) throws IOException {
        int i2;
        Response responseSimpleCommand = simpleCommand("LIST " + i);
        if (!responseSimpleCommand.ok || responseSimpleCommand.data == null) {
            i2 = -1;
        } else {
            try {
                StringTokenizer stringTokenizer = new StringTokenizer(responseSimpleCommand.data);
                stringTokenizer.nextToken();
                i2 = Integer.parseInt(stringTokenizer.nextToken());
            } catch (RuntimeException unused) {
                i2 = -1;
            }
        }
        return i2;
    }

    synchronized InputStream list() throws IOException {
        return multilineCommand("LIST", 128).bytes;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0095 A[Catch: all -> 0x0092, TryCatch #0 {all -> 0x0092, blocks: (B:6:0x0012, B:8:0x0016, B:10:0x0042, B:12:0x0046, B:16:0x005d, B:18:0x0067, B:22:0x007d, B:24:0x0085, B:25:0x008d, B:49:0x0103, B:52:0x0109, B:54:0x0113, B:55:0x012a, B:28:0x0095, B:30:0x00af, B:35:0x00b7, B:37:0x00bb, B:39:0x00d2, B:43:0x00db, B:45:0x00e5, B:48:0x00fa), top: B:63:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x00af A[Catch: all -> 0x0092, TRY_LEAVE, TryCatch #0 {all -> 0x0092, blocks: (B:6:0x0012, B:8:0x0016, B:10:0x0042, B:12:0x0046, B:16:0x005d, B:18:0x0067, B:22:0x007d, B:24:0x0085, B:25:0x008d, B:49:0x0103, B:52:0x0109, B:54:0x0113, B:55:0x012a, B:28:0x0095, B:30:0x00af, B:35:0x00b7, B:37:0x00bb, B:39:0x00d2, B:43:0x00db, B:45:0x00e5, B:48:0x00fa), top: B:63:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:34:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:39:0x00d2 A[Catch: all -> 0x0092, RuntimeException -> 0x00fa, TryCatch #0 {all -> 0x0092, blocks: (B:6:0x0012, B:8:0x0016, B:10:0x0042, B:12:0x0046, B:16:0x005d, B:18:0x0067, B:22:0x007d, B:24:0x0085, B:25:0x008d, B:49:0x0103, B:52:0x0109, B:54:0x0113, B:55:0x012a, B:28:0x0095, B:30:0x00af, B:35:0x00b7, B:37:0x00bb, B:39:0x00d2, B:43:0x00db, B:45:0x00e5, B:48:0x00fa), top: B:63:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:47:0x00f9  */
    /* JADX WARN: Instruction removed from duplicated block: B:28:0x0095, please report this as an issue */
    synchronized InputStream retr(int i, int i2) throws IOException {
        Response response;
        StringTokenizer stringTokenizer;
        String strNextToken;
        if (i2 == 0) {
            try {
                if (this.pipelining) {
                    String str = "LIST " + i;
                    batchCommandStart(str);
                    issueCommand(str);
                    String str2 = "RETR " + i;
                    batchCommandContinue(str2);
                    issueCommand(str2);
                    Response response2 = readResponse();
                    if (response2.ok && response2.data != null) {
                        try {
                            StringTokenizer stringTokenizer2 = new StringTokenizer(response2.data);
                            stringTokenizer2.nextToken();
                            int i3 = Integer.parseInt(stringTokenizer2.nextToken());
                            if (i3 > 1073741824 || i3 < 0) {
                                i2 = 0;
                            } else {
                                try {
                                    if (this.logger.isLoggable(Level.FINE)) {
                                        this.logger.fine("pipeline message size " + i3);
                                    }
                                    i3 += 128;
                                } catch (RuntimeException unused) {
                                }
                                i2 = i3;
                            }
                        } catch (RuntimeException unused2) {
                        }
                    }
                    response = readResponse();
                    if (response.ok) {
                        response.bytes = readMultilineResponse(i2 + 128);
                    }
                    batchCommandEnd();
                } else {
                    String str3 = "RETR " + i;
                    multilineCommandStart(str3);
                    issueCommand(str3);
                    response = readResponse();
                    if (!response.ok) {
                        multilineCommandEnd();
                        return null;
                    }
                    if (i2 <= 0 && response.data != null) {
                        try {
                            stringTokenizer = new StringTokenizer(response.data);
                            strNextToken = stringTokenizer.nextToken();
                            if (stringTokenizer.nextToken().equals("octets")) {
                                i2 = Integer.parseInt(strNextToken);
                                if (i2 <= 1073741824 || i2 < 0) {
                                    i2 = 0;
                                } else {
                                    if (this.logger.isLoggable(Level.FINE)) {
                                        this.logger.fine("guessing message size: " + i2);
                                    }
                                    i2 += 128;
                                }
                            }
                        } catch (RuntimeException unused3) {
                        }
                    }
                    response.bytes = readMultilineResponse(i2);
                    multilineCommandEnd();
                }
            } catch (Throwable th) {
                throw th;
            }
        } else {
            String str4 = "RETR " + i;
            multilineCommandStart(str4);
            issueCommand(str4);
            response = readResponse();
            if (!response.ok) {
                multilineCommandEnd();
                return null;
            }
            if (i2 <= 0) {
                stringTokenizer = new StringTokenizer(response.data);
                strNextToken = stringTokenizer.nextToken();
                if (stringTokenizer.nextToken().equals("octets")) {
                    i2 = Integer.parseInt(strNextToken);
                    if (i2 <= 1073741824) {
                        i2 = 0;
                    } else {
                        i2 = 0;
                    }
                }
            }
            response.bytes = readMultilineResponse(i2);
            multilineCommandEnd();
        }
        if (response.ok && i2 > 0 && this.logger.isLoggable(Level.FINE)) {
            this.logger.fine("got message size " + response.bytes.available());
        }
        return response.bytes;
    }

    synchronized boolean retr(int i, OutputStream outputStream) throws IOException {
        int i2;
        String str = "RETR " + i;
        multilineCommandStart(str);
        issueCommand(str);
        if (!readResponse().ok) {
            multilineCommandEnd();
            return false;
        }
        Throwable e = null;
        int i3 = 10;
        while (true) {
            try {
                i2 = this.input.read();
                if (i2 < 0) {
                    break;
                }
                if (i3 == 10 && i2 == 46) {
                    i3 = this.input.read();
                    if (i3 == 13) {
                        i2 = this.input.read();
                        break;
                    }
                } else {
                    i3 = i2;
                }
                if (e == null) {
                    try {
                        outputStream.write(i3);
                    } catch (IOException e2) {
                        e = e2;
                        this.logger.log(Level.FINE, "exception while streaming", e);
                    } catch (RuntimeException e3) {
                        e = e3;
                        this.logger.log(Level.FINE, "exception while streaming", e);
                    }
                }
            } catch (InterruptedIOException e4) {
                try {
                    this.socket.close();
                } catch (IOException unused) {
                }
                throw e4;
            }
        }
        if (i2 < 0) {
            throw new EOFException("EOF on socket");
        }
        if (e != null) {
            if (e instanceof IOException) {
                throw ((IOException) e);
            }
            if (e instanceof RuntimeException) {
                throw ((RuntimeException) e);
            }
        }
        multilineCommandEnd();
        return true;
    }

    synchronized InputStream top(int i, int i2) throws IOException {
        return multilineCommand("TOP " + i + " " + i2, 0).bytes;
    }

    synchronized boolean dele(int i) throws IOException {
        return simpleCommand("DELE " + i).ok;
    }

    synchronized String uidl(int i) throws IOException {
        Response responseSimpleCommand = simpleCommand("UIDL " + i);
        if (!responseSimpleCommand.ok) {
            return null;
        }
        int iIndexOf = responseSimpleCommand.data.indexOf(32);
        if (iIndexOf <= 0) {
            return null;
        }
        return responseSimpleCommand.data.substring(iIndexOf + 1);
    }

    synchronized boolean uidl(String[] strArr) throws IOException {
        int i;
        Response responseMultilineCommand = multilineCommand("UIDL", strArr.length * 15);
        if (!responseMultilineCommand.ok) {
            return false;
        }
        LineInputStream lineInputStream = new LineInputStream(responseMultilineCommand.bytes);
        while (true) {
            String line = lineInputStream.readLine();
            if (line != null) {
                int iIndexOf = line.indexOf(32);
                if (iIndexOf >= 1 && iIndexOf < line.length() && (i = Integer.parseInt(line.substring(0, iIndexOf))) > 0 && i <= strArr.length) {
                    strArr[i - 1] = line.substring(iIndexOf + 1);
                }
            } else {
                try {
                    break;
                } catch (IOException unused) {
                }
            }
        }
        responseMultilineCommand.bytes.close();
        return true;
    }

    synchronized boolean noop() throws IOException {
        return simpleCommand("NOOP").ok;
    }

    synchronized boolean rset() throws IOException {
        return simpleCommand("RSET").ok;
    }

    synchronized boolean stls() throws IOException {
        if (this.socket instanceof SSLSocket) {
            return true;
        }
        Response responseSimpleCommand = simpleCommand("STLS");
        if (responseSimpleCommand.ok) {
            try {
                this.socket = SocketFetcher.startTLS(this.socket, this.host, this.props, this.prefix);
                initStreams();
            } catch (IOException e) {
                try {
                    this.socket.close();
                    this.socket = null;
                    this.input = null;
                    this.output = null;
                    IOException iOException = new IOException("Could not convert socket to TLS");
                    iOException.initCause(e);
                    throw iOException;
                } catch (Throwable th) {
                    this.socket = null;
                    this.input = null;
                    this.output = null;
                    throw th;
                }
            }
        }
        return responseSimpleCommand.ok;
    }

    synchronized boolean isSSL() {
        return this.socket instanceof SSLSocket;
    }

    synchronized InputStream capa() throws IOException {
        Response responseMultilineCommand = multilineCommand("CAPA", 128);
        if (!responseMultilineCommand.ok) {
            return null;
        }
        return responseMultilineCommand.bytes;
    }

    private Response simpleCommand(String str) throws IOException {
        simpleCommandStart(str);
        issueCommand(str);
        Response response = readResponse();
        simpleCommandEnd();
        return response;
    }

    private void issueCommand(String str) throws IOException {
        if (this.socket == null) {
            throw new IOException("Folder is closed");
        }
        if (str != null) {
            this.output.print(str + "\r\n");
            this.output.flush();
        }
    }

    private Response readResponse() throws IOException {
        try {
            String line = this.input.readLine();
            if (line == null) {
                this.traceLogger.finest("<EOF>");
                throw new EOFException("EOF on socket");
            }
            Response response = new Response();
            if (line.startsWith("+OK")) {
                response.ok = true;
            } else if (line.startsWith("-ERR")) {
                response.ok = false;
            } else {
                throw new IOException("Unexpected response: " + line);
            }
            int iIndexOf = line.indexOf(32);
            if (iIndexOf >= 0) {
                response.data = line.substring(iIndexOf + 1);
            }
            return response;
        } catch (InterruptedIOException e) {
            try {
                this.socket.close();
            } catch (IOException unused) {
            }
            throw new EOFException(e.getMessage());
        } catch (SocketException e2) {
            try {
                this.socket.close();
            } catch (IOException unused2) {
            }
            throw new EOFException(e2.getMessage());
        }
    }

    private Response multilineCommand(String str, int i) throws IOException {
        multilineCommandStart(str);
        issueCommand(str);
        Response response = readResponse();
        if (!response.ok) {
            multilineCommandEnd();
            return response;
        }
        response.bytes = readMultilineResponse(i);
        multilineCommandEnd();
        return response;
    }

    private InputStream readMultilineResponse(int i) throws IOException {
        int i2;
        SharedByteArrayOutputStream sharedByteArrayOutputStream = new SharedByteArrayOutputStream(i);
        int i3 = 10;
        while (true) {
            try {
                i2 = this.input.read();
                if (i2 < 0) {
                    break;
                }
                if (i3 == 10 && i2 == 46) {
                    i3 = this.input.read();
                    if (i3 == 13) {
                        i2 = this.input.read();
                        break;
                    }
                } else {
                    i3 = i2;
                }
                sharedByteArrayOutputStream.write(i3);
            } catch (InterruptedIOException e) {
                try {
                    this.socket.close();
                } catch (IOException unused) {
                }
                throw e;
            }
        }
        if (i2 < 0) {
            throw new EOFException("EOF on socket");
        }
        return sharedByteArrayOutputStream.toStream();
    }

    protected boolean isTracing() {
        return this.traceLogger.isLoggable(Level.FINEST);
    }

    private void suspendTracing() {
        if (this.traceLogger.isLoggable(Level.FINEST)) {
            this.traceInput.setTrace(false);
            this.traceOutput.setTrace(false);
        }
    }

    private void resumeTracing() {
        if (this.traceLogger.isLoggable(Level.FINEST)) {
            this.traceInput.setTrace(true);
            this.traceOutput.setTrace(true);
        }
    }
}
