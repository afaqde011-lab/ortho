package javax.mail;

import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.EventListener;
import java.util.Vector;
import java.util.concurrent.Executor;
import javax.mail.event.ConnectionEvent;
import javax.mail.event.ConnectionListener;
import javax.mail.event.MailEvent;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class Service implements AutoCloseable {
    private boolean connected = false;
    private final Vector<ConnectionListener> connectionListeners = new Vector<>();
    protected boolean debug;
    private final EventQueue q;
    protected Session session;
    protected volatile URLName url;

    protected Service(Session session, URLName uRLName) {
        int port;
        String property;
        String str;
        String file;
        String password;
        String property2 = null;
        this.url = null;
        this.debug = false;
        this.session = session;
        this.debug = session.getDebug();
        this.url = uRLName;
        if (this.url != null) {
            String protocol = this.url.getProtocol();
            String host = this.url.getHost();
            port = this.url.getPort();
            property = this.url.getUsername();
            password = this.url.getPassword();
            file = this.url.getFile();
            str = protocol;
            property2 = host;
        } else {
            port = -1;
            property = null;
            str = null;
            file = null;
            password = null;
        }
        int i = port;
        if (str != null) {
            if (property2 == null) {
                property2 = session.getProperty("mail." + str + ".host");
            }
            if (property == null) {
                property = session.getProperty("mail." + str + ".user");
            }
        }
        String property3 = property2 == null ? session.getProperty("mail.host") : property2;
        property = property == null ? session.getProperty("mail.user") : property;
        if (property == null) {
            try {
                property = System.getProperty("user.name");
            } catch (SecurityException unused) {
            }
        }
        this.url = new URLName(str, property3, i, file, property, password);
        String property4 = session.getProperties().getProperty("mail.event.scope", "folder");
        Executor executor = (Executor) session.getProperties().get("mail.event.executor");
        if (property4.equalsIgnoreCase("application")) {
            this.q = EventQueue.getApplicationEventQueue(executor);
        } else if (property4.equalsIgnoreCase("session")) {
            this.q = session.getEventQueue();
        } else {
            this.q = new EventQueue(executor);
        }
    }

    public void addConnectionListener(ConnectionListener connectionListener) {
        this.connectionListeners.addElement(connectionListener);
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() throws MessagingException {
        setConnected(false);
        notifyConnectionListeners(3);
    }

    public void connect() throws MessagingException {
        connect(null, null, null);
    }

    /* JADX WARN: Code duplicated, block: B:59:0x0103 A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:62:0x0112 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:63:0x0114 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x0116 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:65:0x0118 A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0120 A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:69:0x0128 A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:71:0x0130 A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:72:0x0131 A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x013d A[Catch: all -> 0x015b, TryCatch #1 {, blocks: (B:4:0x0005, B:6:0x000b, B:8:0x0010, B:10:0x0018, B:13:0x0021, B:15:0x0029, B:17:0x0031, B:22:0x004c, B:27:0x005c, B:29:0x0075, B:31:0x008e, B:34:0x0099, B:36:0x00a3, B:39:0x00ae, B:41:0x00b2, B:44:0x00cb, B:52:0x00e8, B:56:0x00f1, B:65:0x0118, B:66:0x011f, B:67:0x0120, B:68:0x0127, B:69:0x0128, B:70:0x012f, B:71:0x0130, B:72:0x0131, B:74:0x013d, B:75:0x014b, B:57:0x00f5, B:59:0x0103, B:45:0x00d4, B:47:0x00de, B:19:0x003a, B:21:0x0046, B:78:0x0153, B:79:0x015a), top: B:88:0x0005 }] */
    /* JADX WARN: Code duplicated, block: B:91:0x00f1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public synchronized void connect(String str, int i, String str2, String str3) throws MessagingException {
        String str4;
        String file;
        String str5;
        String str6;
        boolean z;
        PasswordAuthentication passwordAuthenticationRequestPasswordAuthentication;
        String str7;
        if (isConnected()) {
            throw new IllegalStateException("already connected");
        }
        InetAddress byName = null;
        if (this.url != null) {
            String protocol = this.url.getProtocol();
            if (str == null) {
                str = this.url.getHost();
            }
            if (i == -1) {
                i = this.url.getPort();
            }
            if (str2 == null) {
                str2 = this.url.getUsername();
                if (str3 == null) {
                    str3 = this.url.getPassword();
                }
            } else if (str3 == null && str2.equals(this.url.getUsername())) {
                str3 = this.url.getPassword();
            }
            str4 = protocol;
            file = this.url.getFile();
        } else {
            str4 = null;
            file = null;
        }
        int i2 = i;
        if (str4 != null) {
            if (str == null) {
                str = this.session.getProperty("mail." + str4 + ".host");
            }
            if (str2 == null) {
                str2 = this.session.getProperty("mail." + str4 + ".user");
            }
        }
        if (str == null) {
            str = this.session.getProperty("mail.host");
        }
        String str8 = str;
        if (str2 == null) {
            str2 = this.session.getProperty("mail.user");
        }
        if (str2 == null) {
            try {
                str2 = System.getProperty("user.name");
            } catch (SecurityException unused) {
            }
        }
        String userName = str2;
        boolean zProtocolConnect = false;
        try {
            if (str3 != null || this.url == null) {
                str5 = str8;
                str6 = file;
            } else {
                str5 = str8;
                str6 = file;
                setURLName(new URLName(str4, str8, i2, file, userName, null));
                PasswordAuthentication passwordAuthentication = this.session.getPasswordAuthentication(getURLName());
                if (passwordAuthentication == null) {
                    z = true;
                } else if (userName == null) {
                    userName = passwordAuthentication.getUserName();
                    str3 = passwordAuthentication.getPassword();
                } else if (userName.equals(passwordAuthentication.getUserName())) {
                    str3 = passwordAuthentication.getPassword();
                }
                zProtocolConnect = protocolConnect(str5, i2, userName, str3);
                e = null;
                if (!zProtocolConnect) {
                    try {
                        byName = InetAddress.getByName(str5);
                    } catch (UnknownHostException unused2) {
                    }
                    String str9 = str4;
                    passwordAuthenticationRequestPasswordAuthentication = this.session.requestPasswordAuthentication(byName, i2, str9, null, userName);
                    str4 = str9;
                    i2 = i2;
                    if (passwordAuthenticationRequestPasswordAuthentication != null) {
                        userName = passwordAuthenticationRequestPasswordAuthentication.getUserName();
                        str3 = passwordAuthenticationRequestPasswordAuthentication.getPassword();
                        zProtocolConnect = protocolConnect(str5, i2, userName, str3);
                    }
                }
                str7 = str3;
                if (!zProtocolConnect) {
                    if (e == null) {
                        throw e;
                    }
                    if (userName != null) {
                        throw new AuthenticationFailedException("failed to connect, no user name specified?");
                    }
                    if (str7 == null) {
                        throw new AuthenticationFailedException("failed to connect");
                    }
                    throw new AuthenticationFailedException("failed to connect, no password specified?");
                }
                setURLName(new URLName(str4, str5, i2, str6, userName, str7));
                if (z) {
                    this.session.setPasswordAuthentication(getURLName(), new PasswordAuthentication(userName, str7));
                }
                setConnected(true);
                notifyConnectionListeners(1);
            }
            zProtocolConnect = protocolConnect(str5, i2, userName, str3);
            e = null;
        } catch (AuthenticationFailedException e) {
            e = e;
        }
        z = false;
        if (!zProtocolConnect) {
            byName = InetAddress.getByName(str5);
            String str10 = str4;
            passwordAuthenticationRequestPasswordAuthentication = this.session.requestPasswordAuthentication(byName, i2, str10, null, userName);
            str4 = str10;
            i2 = i2;
            if (passwordAuthenticationRequestPasswordAuthentication != null) {
                userName = passwordAuthenticationRequestPasswordAuthentication.getUserName();
                str3 = passwordAuthenticationRequestPasswordAuthentication.getPassword();
                zProtocolConnect = protocolConnect(str5, i2, userName, str3);
            }
        }
        str7 = str3;
        if (!zProtocolConnect) {
            if (e == null) {
                throw e;
            }
            if (userName != null) {
                throw new AuthenticationFailedException("failed to connect, no user name specified?");
            }
            if (str7 == null) {
                throw new AuthenticationFailedException("failed to connect");
            }
            throw new AuthenticationFailedException("failed to connect, no password specified?");
        }
        setURLName(new URLName(str4, str5, i2, str6, userName, str7));
        if (z) {
            this.session.setPasswordAuthentication(getURLName(), new PasswordAuthentication(userName, str7));
        }
        setConnected(true);
        notifyConnectionListeners(1);
    }

    public void connect(String str, String str2) throws MessagingException {
        connect(null, str, str2);
    }

    public void connect(String str, String str2, String str3) throws MessagingException {
        connect(str, -1, str2, str3);
    }

    protected void finalize() throws Throwable {
        try {
            this.q.terminateQueue();
        } finally {
            super.finalize();
        }
    }

    EventQueue getEventQueue() {
        return this.q;
    }

    Session getSession() {
        return this.session;
    }

    public URLName getURLName() {
        URLName uRLName = this.url;
        return (uRLName == null || (uRLName.getPassword() == null && uRLName.getFile() == null)) ? uRLName : new URLName(uRLName.getProtocol(), uRLName.getHost(), uRLName.getPort(), null, uRLName.getUsername(), null);
    }

    public synchronized boolean isConnected() {
        return this.connected;
    }

    protected void notifyConnectionListeners(int i) {
        if (this.connectionListeners.size() > 0) {
            queueEvent(new ConnectionEvent(this, i), this.connectionListeners);
        }
        if (i == 3) {
            this.q.terminateQueue();
        }
    }

    protected boolean protocolConnect(String str, int i, String str2, String str3) throws MessagingException {
        return false;
    }

    protected void queueEvent(MailEvent mailEvent, Vector<? extends EventListener> vector) {
        this.q.enqueue(mailEvent, (Vector) vector.clone());
    }

    public void removeConnectionListener(ConnectionListener connectionListener) {
        this.connectionListeners.removeElement(connectionListener);
    }

    protected synchronized void setConnected(boolean z) {
        this.connected = z;
    }

    protected void setURLName(URLName uRLName) {
        this.url = uRLName;
    }

    public String toString() {
        URLName uRLName = getURLName();
        return uRLName != null ? uRLName.toString() : super.toString();
    }
}
