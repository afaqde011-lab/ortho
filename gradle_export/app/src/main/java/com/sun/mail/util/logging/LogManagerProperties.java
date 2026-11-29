package com.sun.mail.util.logging;

import java.io.File;
import java.io.FileInputStream;
import java.io.ObjectStreamException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.UndeclaredThrowableException;
import java.security.AccessController;
import java.security.PrivilegedAction;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Locale;
import java.util.Properties;
import java.util.logging.ErrorManager;
import java.util.logging.Filter;
import java.util.logging.Formatter;
import java.util.logging.LogManager;
import java.util.logging.LogRecord;
import java.util.logging.Logger;
import java.util.logging.LoggingPermission;
import org.apache.commons.codec.language.Soundex;

/* JADX INFO: loaded from: classes5.dex */
final class LogManagerProperties extends Properties {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Object LOG_MANAGER;
    private static final Method LR_GET_INSTANT;
    private static volatile String[] REFLECT_NAMES = null;
    private static final Method ZDT_OF_INSTANT;
    private static final Method ZI_SYSTEM_DEFAULT;
    private static final long serialVersionUID = -2239983349056806252L;
    private final String prefix;

    /* JADX WARN: Code duplicated, block: B:54:0x00b9  */
    /* JADX WARN: Code restructure failed: missing block: B:66:?, code lost:
    
        throw r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:?, code lost:
    
        throw r1;
     */
    static {
        /*
            java.lang.String r0 = "java.time.ZoneId"
            r1 = 0
            java.lang.Class<java.util.logging.LogRecord> r2 = java.util.logging.LogRecord.class
            java.lang.String r3 = "getInstant"
            java.lang.reflect.Method r2 = r2.getMethod(r3, r1)     // Catch: java.lang.Throwable -> L93 java.lang.LinkageError -> L99 java.lang.Exception -> La3 java.lang.RuntimeException -> Lad
            java.lang.Class r3 = findClass(r0)     // Catch: java.lang.Throwable -> L87 java.lang.LinkageError -> L8a java.lang.Exception -> L8d java.lang.RuntimeException -> L90
            java.lang.String r4 = "systemDefault"
            java.lang.reflect.Method r3 = r3.getMethod(r4, r1)     // Catch: java.lang.Throwable -> L87 java.lang.LinkageError -> L8a java.lang.Exception -> L8d java.lang.RuntimeException -> L90
            int r4 = r3.getModifiers()     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            boolean r4 = java.lang.reflect.Modifier.isStatic(r4)     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            if (r4 == 0) goto L72
            java.lang.String r4 = "java.time.ZonedDateTime"
            java.lang.Class r4 = findClass(r4)     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            java.lang.String r5 = "ofInstant"
            java.lang.String r6 = "java.time.Instant"
            java.lang.Class r6 = findClass(r6)     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            java.lang.Class r0 = findClass(r0)     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            r7 = 2
            java.lang.Class[] r7 = new java.lang.Class[r7]     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            r8 = 0
            r7[r8] = r6     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            r6 = 1
            r7[r6] = r0     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            java.lang.reflect.Method r0 = r4.getMethod(r5, r7)     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            int r4 = r0.getModifiers()     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            boolean r4 = java.lang.reflect.Modifier.isStatic(r4)     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            if (r4 == 0) goto L66
            java.lang.Class<java.lang.Comparable> r4 = java.lang.Comparable.class
            java.lang.Class r5 = r0.getReturnType()     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            boolean r4 = r4.isAssignableFrom(r5)     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            if (r4 == 0) goto L5c
            if (r2 == 0) goto Lb9
            if (r3 == 0) goto Lb9
            if (r0 != 0) goto Lb7
            goto Lb9
        L5c:
            java.lang.NoSuchMethodException r4 = new java.lang.NoSuchMethodException     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            java.lang.String r5 = r0.toString()     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            r4.<init>(r5)     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            throw r4     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
        L66:
            java.lang.NoSuchMethodException r4 = new java.lang.NoSuchMethodException     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            java.lang.String r5 = r0.toString()     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            r4.<init>(r5)     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
            throw r4     // Catch: java.lang.Throwable -> L70 java.lang.LinkageError -> L9c java.lang.Exception -> La6 java.lang.RuntimeException -> Lb0
        L70:
            r1 = move-exception
            goto L98
        L72:
            java.lang.NoSuchMethodException r0 = new java.lang.NoSuchMethodException     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            java.lang.String r4 = r3.toString()     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            r0.<init>(r4)     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
            throw r0     // Catch: java.lang.Throwable -> L7c java.lang.LinkageError -> L81 java.lang.Exception -> L83 java.lang.RuntimeException -> L85
        L7c:
            r0 = move-exception
            r9 = r1
            r1 = r0
            r0 = r9
            goto L98
        L81:
            r0 = r1
            goto L9c
        L83:
            r0 = r1
            goto La6
        L85:
            r0 = r1
            goto Lb0
        L87:
            r0 = move-exception
            r3 = r1
            goto L96
        L8a:
            r0 = r1
            r3 = r0
            goto L9c
        L8d:
            r0 = r1
            r3 = r0
            goto La6
        L90:
            r0 = r1
            r3 = r0
            goto Lb0
        L93:
            r0 = move-exception
            r2 = r1
            r3 = r2
        L96:
            r1 = r0
            r0 = r3
        L98:
            throw r1
        L99:
            r0 = r1
            r2 = r0
            r3 = r2
        L9c:
            if (r2 == 0) goto Lb9
            if (r3 == 0) goto Lb9
            if (r0 != 0) goto Lb7
            goto Lb9
        La3:
            r0 = r1
            r2 = r0
            r3 = r2
        La6:
            if (r2 == 0) goto Lb9
            if (r3 == 0) goto Lb9
            if (r0 != 0) goto Lb7
            goto Lb9
        Lad:
            r0 = r1
            r2 = r0
            r3 = r2
        Lb0:
            if (r2 == 0) goto Lb9
            if (r3 == 0) goto Lb9
            if (r0 != 0) goto Lb7
            goto Lb9
        Lb7:
            r1 = r2
            goto Lbb
        Lb9:
            r0 = r1
            r3 = r0
        Lbb:
            com.sun.mail.util.logging.LogManagerProperties.LR_GET_INSTANT = r1
            com.sun.mail.util.logging.LogManagerProperties.ZI_SYSTEM_DEFAULT = r3
            com.sun.mail.util.logging.LogManagerProperties.ZDT_OF_INSTANT = r0
            java.lang.Object r0 = loadLogManager()
            com.sun.mail.util.logging.LogManagerProperties.LOG_MANAGER = r0
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.sun.mail.util.logging.LogManagerProperties.<clinit>():void");
    }

    private static Object loadLogManager() {
        try {
            return LogManager.getLogManager();
        } catch (LinkageError unused) {
            return readConfiguration();
        } catch (RuntimeException unused2) {
            return readConfiguration();
        }
    }

    private static Properties readConfiguration() {
        Properties properties = new Properties();
        try {
            String property = System.getProperty("java.util.logging.config.file");
            if (property != null) {
                FileInputStream fileInputStream = new FileInputStream(new File(property).getCanonicalFile());
                try {
                    properties.load(fileInputStream);
                    return properties;
                } finally {
                    fileInputStream.close();
                }
            }
        } catch (RuntimeException | Exception | LinkageError unused) {
        }
        return properties;
    }

    static String fromLogManager(String str) {
        str.getClass();
        Object obj = LOG_MANAGER;
        try {
            if (obj instanceof Properties) {
                return ((Properties) obj).getProperty(str);
            }
        } catch (RuntimeException unused) {
        }
        if (obj == null) {
            return null;
        }
        try {
            if (obj instanceof LogManager) {
                return ((LogManager) obj).getProperty(str);
            }
            return null;
        } catch (LinkageError | RuntimeException unused2) {
            return null;
        }
    }

    static void checkLogManagerAccess() {
        Object obj = LOG_MANAGER;
        boolean z = false;
        if (obj != null) {
            try {
                if (obj instanceof LogManager) {
                    z = true;
                    ((LogManager) obj).checkAccess();
                }
            } catch (LinkageError | RuntimeException unused) {
            } catch (SecurityException e) {
                if (z) {
                    throw e;
                }
            }
        }
        if (z) {
            return;
        }
        checkLoggingAccess();
    }

    private static void checkLoggingAccess() {
        Logger logger = Logger.getLogger("global");
        try {
            if (Logger.class == logger.getClass()) {
                logger.removeHandler(null);
                return;
            }
        } catch (NullPointerException unused) {
        }
        SecurityManager securityManager = System.getSecurityManager();
        if (securityManager != null) {
            securityManager.checkPermission(new LoggingPermission("control", null));
        }
    }

    static boolean hasLogManager() {
        Object obj = LOG_MANAGER;
        return (obj == null || (obj instanceof Properties)) ? false : true;
    }

    static Comparable<?> getZonedDateTime(LogRecord logRecord) {
        logRecord.getClass();
        Method method = ZDT_OF_INSTANT;
        if (method != null) {
            try {
                return (Comparable) method.invoke(null, LR_GET_INSTANT.invoke(logRecord, null), ZI_SYSTEM_DEFAULT.invoke(null, null));
            } catch (RuntimeException | Exception unused) {
            } catch (InvocationTargetException e) {
                Throwable cause = e.getCause();
                if (cause instanceof Error) {
                    throw ((Error) cause);
                }
                if (cause instanceof RuntimeException) {
                    throw ((RuntimeException) cause);
                }
                throw new UndeclaredThrowableException(e);
            }
        }
        return null;
    }

    static String getLocalHost(Object obj) throws Exception {
        try {
            Method method = obj.getClass().getMethod("getLocalHost", null);
            if (!Modifier.isStatic(method.getModifiers()) && method.getReturnType() == String.class) {
                return (String) method.invoke(obj, null);
            }
            throw new NoSuchMethodException(method.toString());
        } catch (ExceptionInInitializerError e) {
            throw wrapOrThrow(e);
        } catch (InvocationTargetException e2) {
            throw paramOrError(e2);
        }
    }

    static long parseDurationToMillis(CharSequence charSequence) throws Exception {
        try {
            Class<?> clsFindClass = findClass("java.time.Duration");
            Method method = clsFindClass.getMethod("parse", CharSequence.class);
            if (!clsFindClass.isAssignableFrom(method.getReturnType()) || !Modifier.isStatic(method.getModifiers())) {
                throw new NoSuchMethodException(method.toString());
            }
            Method method2 = clsFindClass.getMethod("toMillis", null);
            if (!Long.TYPE.isAssignableFrom(method2.getReturnType()) || Modifier.isStatic(method2.getModifiers())) {
                throw new NoSuchMethodException(method2.toString());
            }
            return ((Long) method2.invoke(method.invoke(null, charSequence), null)).longValue();
        } catch (ExceptionInInitializerError e) {
            throw wrapOrThrow(e);
        } catch (InvocationTargetException e2) {
            throw paramOrError(e2);
        }
    }

    static String toLanguageTag(Locale locale) {
        String language = locale.getLanguage();
        String country = locale.getCountry();
        String variant = locale.getVariant();
        char[] cArr = new char[language.length() + country.length() + variant.length() + 2];
        int length = language.length();
        language.getChars(0, length, cArr, 0);
        if (country.length() != 0 || (language.length() != 0 && variant.length() != 0)) {
            cArr[length] = Soundex.SILENT_MARKER;
            int i = length + 1;
            country.getChars(0, country.length(), cArr, i);
            length = i + country.length();
        }
        if (variant.length() != 0 && (language.length() != 0 || country.length() != 0)) {
            cArr[length] = Soundex.SILENT_MARKER;
            int i2 = length + 1;
            variant.getChars(0, variant.length(), cArr, i2);
            length = i2 + variant.length();
        }
        return String.valueOf(cArr, 0, length);
    }

    static Filter newFilter(String str) throws Exception {
        return (Filter) newObjectFrom(str, Filter.class);
    }

    static Formatter newFormatter(String str) throws Exception {
        return (Formatter) newObjectFrom(str, Formatter.class);
    }

    static Comparator<? super LogRecord> newComparator(String str) throws Exception {
        return (Comparator) newObjectFrom(str, Comparator.class);
    }

    static <T> Comparator<T> reverseOrder(Comparator<T> comparator) {
        comparator.getClass();
        Comparator<T> comparator2 = null;
        try {
            try {
                Method method = comparator.getClass().getMethod("reversed", null);
                if (!Modifier.isStatic(method.getModifiers()) && Comparator.class.isAssignableFrom(method.getReturnType())) {
                    try {
                        comparator2 = (Comparator) method.invoke(comparator, null);
                    } catch (ExceptionInInitializerError e) {
                        throw wrapOrThrow(e);
                    }
                }
            } catch (IllegalAccessException | NoSuchMethodException | RuntimeException unused) {
            }
        } catch (InvocationTargetException e2) {
            paramOrError(e2);
        }
        return comparator2 == null ? Collections.reverseOrder(comparator) : comparator2;
    }

    static ErrorManager newErrorManager(String str) throws Exception {
        return (ErrorManager) newObjectFrom(str, ErrorManager.class);
    }

    static boolean isStaticUtilityClass(String str) throws Exception {
        Class<?> clsFindClass = findClass(str);
        if (clsFindClass != Object.class) {
            Method[] methods = clsFindClass.getMethods();
            if (methods.length != 0) {
                for (Method method : methods) {
                    if (method.getDeclaringClass() != Object.class && !Modifier.isStatic(method.getModifiers())) {
                        return false;
                    }
                }
                return true;
            }
        }
        return false;
    }

    static boolean isReflectionClass(String str) throws Exception {
        String[] strArrReflectionClassNames = REFLECT_NAMES;
        if (strArrReflectionClassNames == null) {
            strArrReflectionClassNames = reflectionClassNames();
            REFLECT_NAMES = strArrReflectionClassNames;
        }
        for (String str2 : strArrReflectionClassNames) {
            if (str.equals(str2)) {
                return true;
            }
        }
        findClass(str);
        return false;
    }

    private static String[] reflectionClassNames() throws Exception {
        try {
            HashSet hashSet = new HashSet();
            Throwable th = (Throwable) Throwable.class.getConstructor(null).newInstance(null);
            for (StackTraceElement stackTraceElement : th.getStackTrace()) {
                if (LogManagerProperties.class.getName().equals(stackTraceElement.getClassName())) {
                    break;
                }
                hashSet.add(stackTraceElement.getClassName());
            }
            Throwable.class.getMethod("fillInStackTrace", null).invoke(th, null);
            for (StackTraceElement stackTraceElement2 : th.getStackTrace()) {
                if (LogManagerProperties.class.getName().equals(stackTraceElement2.getClassName())) {
                    break;
                }
                hashSet.add(stackTraceElement2.getClassName());
            }
            return (String[]) hashSet.toArray(new String[hashSet.size()]);
        } catch (InvocationTargetException e) {
            throw paramOrError(e);
        }
    }

    static <T> T newObjectFrom(String str, Class<T> cls) throws Exception {
        try {
            Class<?> clsFindClass = findClass(str);
            if (cls.isAssignableFrom(clsFindClass)) {
                try {
                    return cls.cast(clsFindClass.getConstructor(null).newInstance(null));
                } catch (InvocationTargetException e) {
                    throw paramOrError(e);
                }
            }
            throw new ClassCastException(clsFindClass.getName() + " cannot be cast to " + cls.getName());
        } catch (ExceptionInInitializerError e2) {
            throw wrapOrThrow(e2);
        } catch (NoClassDefFoundError e3) {
            throw new ClassNotFoundException(e3.toString(), e3);
        }
    }

    private static Exception paramOrError(InvocationTargetException invocationTargetException) {
        Throwable cause = invocationTargetException.getCause();
        if (cause == null || (!(cause instanceof VirtualMachineError) && !(cause instanceof ThreadDeath))) {
            return invocationTargetException;
        }
        throw ((Error) cause);
    }

    private static InvocationTargetException wrapOrThrow(ExceptionInInitializerError exceptionInInitializerError) {
        if (exceptionInInitializerError.getCause() instanceof Error) {
            throw exceptionInInitializerError;
        }
        return new InvocationTargetException(exceptionInInitializerError);
    }

    private static Class<?> findClass(String str) throws ClassNotFoundException {
        ClassLoader[] classLoaders = getClassLoaders();
        ClassLoader classLoader = classLoaders[0];
        if (classLoader != null) {
            try {
                return Class.forName(str, false, classLoader);
            } catch (ClassNotFoundException unused) {
                return tryLoad(str, classLoaders[1]);
            }
        }
        return tryLoad(str, classLoaders[1]);
    }

    private static Class<?> tryLoad(String str, ClassLoader classLoader) throws ClassNotFoundException {
        if (classLoader != null) {
            return Class.forName(str, false, classLoader);
        }
        return Class.forName(str);
    }

    private static ClassLoader[] getClassLoaders() {
        return (ClassLoader[]) AccessController.doPrivileged(new PrivilegedAction<ClassLoader[]>() { // from class: com.sun.mail.util.logging.LogManagerProperties.1
            @Override // java.security.PrivilegedAction
            public ClassLoader[] run() {
                ClassLoader[] classLoaderArr = new ClassLoader[2];
                try {
                    classLoaderArr[0] = ClassLoader.getSystemClassLoader();
                } catch (SecurityException unused) {
                    classLoaderArr[0] = null;
                }
                try {
                    classLoaderArr[1] = Thread.currentThread().getContextClassLoader();
                } catch (SecurityException unused2) {
                    classLoaderArr[1] = null;
                }
                return classLoaderArr;
            }
        });
    }

    LogManagerProperties(Properties properties, String str) {
        super(properties);
        if (properties == null || str == null) {
            throw null;
        }
        this.prefix = str;
    }

    @Override // java.util.Hashtable
    public synchronized Object clone() {
        return exportCopy(this.defaults);
    }

    @Override // java.util.Properties
    public synchronized String getProperty(String str) {
        String property;
        property = this.defaults.getProperty(str);
        if (property == null) {
            if (str.length() > 0) {
                property = fromLogManager(this.prefix + '.' + str);
            }
            if (property == null) {
                property = fromLogManager(str);
            }
            if (property != null) {
                super.put(str, property);
            } else {
                Object obj = super.get(str);
                property = obj instanceof String ? (String) obj : null;
            }
        }
        return property;
    }

    @Override // java.util.Properties
    public String getProperty(String str, String str2) {
        String property = getProperty(str);
        return property == null ? str2 : property;
    }

    @Override // java.util.Hashtable, java.util.Dictionary, java.util.Map
    public synchronized Object get(Object obj) {
        Object property;
        property = obj instanceof String ? getProperty((String) obj) : null;
        if (property == null && (property = this.defaults.get(obj)) == null && !this.defaults.containsKey(obj)) {
            property = super.get(obj);
        }
        return property;
    }

    @Override // java.util.Hashtable, java.util.Dictionary, java.util.Map
    public synchronized Object put(Object obj, Object obj2) {
        if ((obj instanceof String) && (obj2 instanceof String)) {
            Object objPreWrite = preWrite(obj);
            Object objPut = super.put(obj, obj2);
            if (objPut != null) {
                objPreWrite = objPut;
            }
            return objPreWrite;
        }
        return super.put(obj, obj2);
    }

    @Override // java.util.Properties
    public Object setProperty(String str, String str2) {
        return put(str, str2);
    }

    @Override // java.util.Hashtable, java.util.Map
    public synchronized boolean containsKey(Object obj) {
        boolean z;
        boolean z2 = true;
        z = (obj instanceof String) && getProperty((String) obj) != null;
        if (!z) {
            if (!this.defaults.containsKey(obj) && !super.containsKey(obj)) {
                z2 = false;
            }
            z = z2;
        }
        return z;
    }

    @Override // java.util.Hashtable, java.util.Dictionary, java.util.Map
    public synchronized Object remove(Object obj) {
        Object objPreWrite;
        objPreWrite = preWrite(obj);
        Object objRemove = super.remove(obj);
        if (objRemove != null) {
            objPreWrite = objRemove;
        }
        return objPreWrite;
    }

    @Override // java.util.Properties
    public Enumeration<?> propertyNames() {
        return super.propertyNames();
    }

    @Override // java.util.Hashtable, java.util.Map
    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        if (obj instanceof Properties) {
            return super.equals(obj);
        }
        return false;
    }

    @Override // java.util.Hashtable, java.util.Map
    public int hashCode() {
        return super.hashCode();
    }

    private Object preWrite(Object obj) {
        return get(obj);
    }

    private Properties exportCopy(Properties properties) {
        Thread.holdsLock(this);
        Properties properties2 = new Properties(properties);
        properties2.putAll(this);
        return properties2;
    }

    private synchronized Object writeReplace() throws ObjectStreamException {
        return exportCopy((Properties) this.defaults.clone());
    }
}
