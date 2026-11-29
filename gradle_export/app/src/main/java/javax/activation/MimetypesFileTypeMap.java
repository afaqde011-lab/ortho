package javax.activation;

import com.sun.activation.registries.LogSupport;
import com.sun.activation.registries.MimeTypeFile;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.util.Vector;

/* JADX INFO: loaded from: classes5.dex */
public class MimetypesFileTypeMap extends FileTypeMap {
    private static final int PROG = 0;
    static /* synthetic */ Class class$javax$activation$MimetypesFileTypeMap = null;
    private static MimeTypeFile defDB = null;
    private static String defaultType = "application/octet-stream";
    private MimeTypeFile[] DB;

    public MimetypesFileTypeMap() throws Throwable {
        MimeTypeFile mimeTypeFileLoadFile;
        Vector vector = new Vector(5);
        vector.addElement(null);
        LogSupport.log("MimetypesFileTypeMap: load HOME");
        try {
            String property = System.getProperty("user.home");
            if (property != null && (mimeTypeFileLoadFile = loadFile(new StringBuffer().append(property).append(File.separator).append(".mime.types").toString())) != null) {
                vector.addElement(mimeTypeFileLoadFile);
            }
        } catch (SecurityException unused) {
        }
        LogSupport.log("MimetypesFileTypeMap: load SYS");
        try {
            MimeTypeFile mimeTypeFileLoadFile2 = loadFile(new StringBuffer().append(System.getProperty("java.home")).append(File.separator).append("lib").append(File.separator).append("mime.types").toString());
            if (mimeTypeFileLoadFile2 != null) {
                vector.addElement(mimeTypeFileLoadFile2);
            }
        } catch (SecurityException unused2) {
        }
        LogSupport.log("MimetypesFileTypeMap: load JAR");
        loadAllResources(vector, "META-INF/mime.types");
        LogSupport.log("MimetypesFileTypeMap: load DEF");
        Class clsClass$ = class$javax$activation$MimetypesFileTypeMap;
        if (clsClass$ == null) {
            clsClass$ = class$("javax.activation.MimetypesFileTypeMap");
            class$javax$activation$MimetypesFileTypeMap = clsClass$;
        }
        synchronized (clsClass$) {
            if (defDB == null) {
                defDB = loadResource("/META-INF/mimetypes.default");
            }
        }
        MimeTypeFile mimeTypeFile = defDB;
        if (mimeTypeFile != null) {
            vector.addElement(mimeTypeFile);
        }
        MimeTypeFile[] mimeTypeFileArr = new MimeTypeFile[vector.size()];
        this.DB = mimeTypeFileArr;
        vector.copyInto(mimeTypeFileArr);
    }

    static /* synthetic */ Class class$(String str) throws Throwable {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError().initCause(e);
        }
    }

    /* JADX WARN: Code duplicated, block: B:46:0x004a A[EXC_TOP_SPLITTER, PHI: r4
  0x004a: PHI (r4v5 java.io.InputStream) = (r4v3 java.io.InputStream), (r4v4 java.io.InputStream), (r4v7 java.io.InputStream) binds: [B:29:0x006e, B:35:0x0087, B:14:0x0048] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x008f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Not initialized variable reg: 4, insn: 0x008c: MOVE (r3 I:??[OBJECT, ARRAY]) = (r4 I:??[OBJECT, ARRAY]), block:B:39:0x008c */
    private MimeTypeFile loadResource(String str) throws Throwable {
        InputStream resourceAsStream;
        InputStream inputStream;
        InputStream inputStream2 = null;
        try {
            try {
                resourceAsStream = SecuritySupport.getResourceAsStream(getClass(), str);
                try {
                    if (resourceAsStream != null) {
                        MimeTypeFile mimeTypeFile = new MimeTypeFile(resourceAsStream);
                        if (LogSupport.isLoggable()) {
                            LogSupport.log(new StringBuffer("MimetypesFileTypeMap: successfully loaded mime types file: ").append(str).toString());
                        }
                        if (resourceAsStream != null) {
                            try {
                                resourceAsStream.close();
                            } catch (IOException unused) {
                            }
                        }
                        return mimeTypeFile;
                    }
                    if (LogSupport.isLoggable()) {
                        LogSupport.log(new StringBuffer("MimetypesFileTypeMap: not loading mime types file: ").append(str).toString());
                    }
                    if (resourceAsStream != null) {
                        try {
                            resourceAsStream.close();
                        } catch (IOException unused2) {
                        }
                    }
                    return null;
                } catch (IOException e) {
                    e = e;
                    if (LogSupport.isLoggable()) {
                        LogSupport.log(new StringBuffer("MimetypesFileTypeMap: can't load ").append(str).toString(), e);
                    }
                    if (resourceAsStream != null) {
                        resourceAsStream.close();
                    }
                } catch (SecurityException e2) {
                    e = e2;
                    if (LogSupport.isLoggable()) {
                        LogSupport.log(new StringBuffer("MimetypesFileTypeMap: can't load ").append(str).toString(), e);
                    }
                    if (resourceAsStream != null) {
                        resourceAsStream.close();
                    }
                }
            } catch (Throwable th) {
                th = th;
                inputStream2 = inputStream;
                if (inputStream2 != null) {
                    try {
                        inputStream2.close();
                    } catch (IOException unused3) {
                    }
                }
                throw th;
            }
        } catch (IOException e3) {
            e = e3;
            resourceAsStream = null;
        } catch (SecurityException e4) {
            e = e4;
            resourceAsStream = null;
        } catch (Throwable th2) {
            th = th2;
            if (inputStream2 != null) {
                inputStream2.close();
            }
            throw th;
        }
    }

    /* JADX WARN: Code duplicated, block: B:57:0x0100  */
    /* JADX WARN: Code duplicated, block: B:59:0x011a  */
    /* JADX WARN: Code duplicated, block: B:78:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:? A[RETURN, SYNTHETIC] */
    private void loadAllResources(Vector vector, String str) throws Throwable {
        MimeTypeFile mimeTypeFileLoadResource;
        URL[] systemResources;
        int i = 0;
        try {
            ClassLoader contextClassLoader = SecuritySupport.getContextClassLoader();
            if (contextClassLoader == null) {
                contextClassLoader = getClass().getClassLoader();
            }
            if (contextClassLoader != null) {
                systemResources = SecuritySupport.getResources(contextClassLoader, str);
            } else {
                systemResources = SecuritySupport.getSystemResources(str);
            }
            if (systemResources != null) {
                if (LogSupport.isLoggable()) {
                    LogSupport.log("MimetypesFileTypeMap: getResources");
                }
                int i2 = 0;
                while (i < systemResources.length) {
                    try {
                        URL url = systemResources[i];
                        if (LogSupport.isLoggable()) {
                            LogSupport.log(new StringBuffer().append("MimetypesFileTypeMap: URL ").append(url).toString());
                        }
                        InputStream inputStreamOpenStream = null;
                        try {
                            try {
                                inputStreamOpenStream = SecuritySupport.openStream(url);
                                if (inputStreamOpenStream != null) {
                                    vector.addElement(new MimeTypeFile(inputStreamOpenStream));
                                    i2 = 1;
                                    if (LogSupport.isLoggable()) {
                                        LogSupport.log(new StringBuffer().append("MimetypesFileTypeMap: successfully loaded mime types from URL: ").append(url).toString());
                                    }
                                } else if (LogSupport.isLoggable()) {
                                    LogSupport.log(new StringBuffer().append("MimetypesFileTypeMap: not loading mime types from URL: ").append(url).toString());
                                }
                                if (inputStreamOpenStream != null) {
                                    try {
                                        inputStreamOpenStream.close();
                                    } catch (IOException unused) {
                                    }
                                }
                            } catch (Throwable th) {
                                if (inputStreamOpenStream != null) {
                                    try {
                                        inputStreamOpenStream.close();
                                    } catch (IOException unused2) {
                                    }
                                }
                                throw th;
                            }
                        } catch (IOException e) {
                            if (LogSupport.isLoggable()) {
                                LogSupport.log(new StringBuffer().append("MimetypesFileTypeMap: can't load ").append(url).toString(), e);
                            }
                            if (inputStreamOpenStream != null) {
                            }
                        } catch (SecurityException e2) {
                            if (LogSupport.isLoggable()) {
                                LogSupport.log(new StringBuffer().append("MimetypesFileTypeMap: can't load ").append(url).toString(), e2);
                            }
                            if (inputStreamOpenStream != null) {
                            }
                        }
                        i++;
                    } catch (Exception e3) {
                        e = e3;
                        i = i2;
                        if (LogSupport.isLoggable()) {
                            LogSupport.log(new StringBuffer("MimetypesFileTypeMap: can't load ").append(str).toString(), e);
                        }
                        if (i == 0) {
                            LogSupport.log("MimetypesFileTypeMap: !anyLoaded");
                            mimeTypeFileLoadResource = loadResource(new StringBuffer("/").append(str).toString());
                            if (mimeTypeFileLoadResource != null) {
                                vector.addElement(mimeTypeFileLoadResource);
                            }
                        }
                    }
                }
                i = i2;
            }
        } catch (Exception e4) {
            e = e4;
        }
        if (i == 0) {
            LogSupport.log("MimetypesFileTypeMap: !anyLoaded");
            mimeTypeFileLoadResource = loadResource(new StringBuffer("/").append(str).toString());
            if (mimeTypeFileLoadResource != null) {
                vector.addElement(mimeTypeFileLoadResource);
            }
        }
    }

    private MimeTypeFile loadFile(String str) {
        try {
            return new MimeTypeFile(str);
        } catch (IOException unused) {
            return null;
        }
    }

    public MimetypesFileTypeMap(String str) throws IOException {
        this();
        this.DB[0] = new MimeTypeFile(str);
    }

    public MimetypesFileTypeMap(InputStream inputStream) {
        this();
        try {
            this.DB[0] = new MimeTypeFile(inputStream);
        } catch (IOException unused) {
        }
    }

    public synchronized void addMimeTypes(String str) {
        MimeTypeFile[] mimeTypeFileArr = this.DB;
        if (mimeTypeFileArr[0] == null) {
            mimeTypeFileArr[0] = new MimeTypeFile();
        }
        this.DB[0].appendToRegistry(str);
    }

    @Override // javax.activation.FileTypeMap
    public String getContentType(File file) {
        return getContentType(file.getName());
    }

    @Override // javax.activation.FileTypeMap
    public synchronized String getContentType(String str) {
        String mIMETypeString;
        int iLastIndexOf = str.lastIndexOf(".");
        if (iLastIndexOf < 0) {
            return defaultType;
        }
        String strSubstring = str.substring(iLastIndexOf + 1);
        if (strSubstring.length() == 0) {
            return defaultType;
        }
        int i = 0;
        while (true) {
            MimeTypeFile[] mimeTypeFileArr = this.DB;
            if (i < mimeTypeFileArr.length) {
                MimeTypeFile mimeTypeFile = mimeTypeFileArr[i];
                if (mimeTypeFile != null && (mIMETypeString = mimeTypeFile.getMIMETypeString(strSubstring)) != null) {
                    return mIMETypeString;
                }
                i++;
            } else {
                return defaultType;
            }
        }
    }
}
