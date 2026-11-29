package com.ibm.icu.impl;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.JarURLConnection;
import java.net.URISyntaxException;
import java.net.URL;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import org.apache.commons.io.IOUtils;

/* JADX INFO: loaded from: classes4.dex */
public abstract class URLHandler {
    private static final boolean DEBUG = ICUDebug.enabled("URLHandler");
    public static final String PROPNAME = "urlhandler.props";
    private static final Map<String, Method> handlers;

    public interface URLVisitor {
        void visit(String str);
    }

    public abstract void guide(URLVisitor uRLVisitor, boolean z, boolean z2);

    /* JADX WARN: Code duplicated, block: B:48:0x00cf A[Catch: all -> 0x00da, TRY_LEAVE, TryCatch #4 {all -> 0x00da, blocks: (B:46:0x00cb, B:48:0x00cf), top: B:63:0x00cb }] */
    /* JADX WARN: Code duplicated, block: B:59:0x00c4 A[EXC_TOP_SPLITTER, PHI: r0 r1
  0x00c4: PHI (r0v4 java.io.BufferedReader) = (r0v3 java.io.BufferedReader), (r0v5 java.io.BufferedReader) binds: [B:49:0x00d4, B:41:0x00c2] A[DONT_GENERATE, DONT_INLINE]
  0x00c4: PHI (r1v4 java.util.HashMap) = (r1v2 java.util.HashMap), (r1v10 java.util.HashMap) binds: [B:49:0x00d4, B:41:0x00c2] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    static {
        Object obj;
        HashMap map;
        BufferedReader bufferedReader = null;
        HashMap map2 = null;
        bufferedReader = null;
        try {
            InputStream resourceAsStream = ClassLoaderUtil.getClassLoader(URLHandler.class).getResourceAsStream(PROPNAME);
            if (resourceAsStream != null) {
                Class<?>[] clsArr = {URL.class};
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(resourceAsStream));
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        String strTrim = line.trim();
                        if (strTrim.length() != 0 && strTrim.charAt(0) != '#') {
                            int iIndexOf = strTrim.indexOf(61);
                            if (iIndexOf == -1) {
                                if (!DEBUG) {
                                    break;
                                }
                                System.err.println("bad urlhandler line: '" + strTrim + "'");
                                break;
                            }
                            String strTrim2 = strTrim.substring(0, iIndexOf).trim();
                            try {
                                Method declaredMethod = Class.forName(strTrim.substring(iIndexOf + 1).trim()).getDeclaredMethod("get", clsArr);
                                if (map2 == null) {
                                    map2 = new HashMap();
                                }
                                map2.put(strTrim2, declaredMethod);
                            } catch (ClassNotFoundException e) {
                                if (DEBUG) {
                                    System.err.println(e);
                                }
                            } catch (NoSuchMethodException e2) {
                                if (DEBUG) {
                                    System.err.println(e2);
                                }
                            } catch (SecurityException e3) {
                                if (DEBUG) {
                                    System.err.println(e3);
                                }
                            }
                            obj = th;
                            map = map2;
                            bufferedReader = bufferedReader2;
                            try {
                                if (DEBUG) {
                                    System.err.println(obj);
                                }
                                if (bufferedReader != null) {
                                    try {
                                        bufferedReader.close();
                                    } catch (IOException unused) {
                                    }
                                }
                                handlers = map;
                            } catch (Throwable th) {
                                if (bufferedReader != null) {
                                    try {
                                        bufferedReader.close();
                                    } catch (IOException unused2) {
                                    }
                                }
                                throw th;
                            }
                        }
                    } catch (Throwable th2) {
                        obj = th2;
                        map = map2;
                        bufferedReader = bufferedReader2;
                        if (DEBUG) {
                            System.err.println(obj);
                        }
                        if (bufferedReader != null) {
                            bufferedReader.close();
                        }
                    }
                }
                bufferedReader2.close();
                map = map2;
                bufferedReader = bufferedReader2;
            } else {
                map = null;
            }
            if (bufferedReader != null) {
                bufferedReader.close();
            }
        } catch (Throwable th3) {
            obj = th3;
            map = null;
        }
        handlers = map;
    }

    public static URLHandler get(URL url) {
        Method method;
        if (url == null) {
            return null;
        }
        String protocol = url.getProtocol();
        Map<String, Method> map = handlers;
        if (map != null && (method = map.get(protocol)) != null) {
            try {
                URLHandler uRLHandler = (URLHandler) method.invoke(null, url);
                if (uRLHandler != null) {
                    return uRLHandler;
                }
            } catch (IllegalAccessException e) {
                if (DEBUG) {
                    System.err.println(e);
                }
            } catch (IllegalArgumentException e2) {
                if (DEBUG) {
                    System.err.println(e2);
                }
            } catch (InvocationTargetException e3) {
                if (DEBUG) {
                    System.err.println(e3);
                }
            }
        }
        return getDefault(url);
    }

    protected static URLHandler getDefault(URL url) {
        String protocol = url.getProtocol();
        try {
            if (protocol.equals("file")) {
                return new FileURLHandler(url);
            }
            if (protocol.equals("jar") || protocol.equals("wsjar")) {
                return new JarURLHandler(url);
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    private static class FileURLHandler extends URLHandler {
        File file;

        FileURLHandler(URL url) {
            try {
                this.file = new File(url.toURI());
            } catch (URISyntaxException unused) {
            }
            File file = this.file;
            if (file == null || !file.exists()) {
                if (URLHandler.DEBUG) {
                    System.err.println("file does not exist - " + url.toString());
                }
                throw new IllegalArgumentException();
            }
        }

        @Override // com.ibm.icu.impl.URLHandler
        public void guide(URLVisitor uRLVisitor, boolean z, boolean z2) {
            if (this.file.isDirectory()) {
                process(uRLVisitor, z, z2, "/", this.file.listFiles());
            } else {
                uRLVisitor.visit(this.file.getName());
            }
        }

        private void process(URLVisitor uRLVisitor, boolean z, boolean z2, String str, File[] fileArr) {
            URLVisitor uRLVisitor2;
            boolean z3;
            boolean z4;
            String name;
            if (fileArr != null) {
                int i = 0;
                while (i < fileArr.length) {
                    File file = fileArr[i];
                    if (!file.isDirectory()) {
                        uRLVisitor2 = uRLVisitor;
                        z3 = z;
                        z4 = z2;
                        if (z4) {
                            name = file.getName();
                        } else {
                            name = str + file.getName();
                        }
                        uRLVisitor2.visit(name);
                    } else if (z) {
                        uRLVisitor2 = uRLVisitor;
                        z3 = z;
                        z4 = z2;
                        process(uRLVisitor2, z3, z4, str + file.getName() + IOUtils.DIR_SEPARATOR_UNIX, file.listFiles());
                    } else {
                        uRLVisitor2 = uRLVisitor;
                        z3 = z;
                        z4 = z2;
                    }
                    i++;
                    uRLVisitor = uRLVisitor2;
                    z = z3;
                    z2 = z4;
                }
            }
        }
    }

    private static class JarURLHandler extends URLHandler {
        JarFile jarFile;
        String prefix;

        JarURLHandler(URL url) {
            String string;
            int iIndexOf;
            try {
                String path = url.getPath();
                this.prefix = path;
                int iLastIndexOf = path.lastIndexOf("!/");
                if (iLastIndexOf >= 0) {
                    this.prefix = this.prefix.substring(iLastIndexOf + 2);
                }
                if (!url.getProtocol().equals("jar") && (iIndexOf = (string = url.toString()).indexOf(":")) != -1) {
                    url = new URL("jar" + string.substring(iIndexOf));
                }
                this.jarFile = ((JarURLConnection) url.openConnection()).getJarFile();
            } catch (Exception e) {
                if (URLHandler.DEBUG) {
                    System.err.println("icurb jar error: " + e);
                }
                throw new IllegalArgumentException("jar error: " + e.getMessage());
            }
        }

        @Override // com.ibm.icu.impl.URLHandler
        public void guide(URLVisitor uRLVisitor, boolean z, boolean z2) {
            String strSubstring;
            int iLastIndexOf;
            try {
                Enumeration<JarEntry> enumerationEntries = this.jarFile.entries();
                while (enumerationEntries.hasMoreElements()) {
                    JarEntry jarEntryNextElement = enumerationEntries.nextElement();
                    if (!jarEntryNextElement.isDirectory()) {
                        String name = jarEntryNextElement.getName();
                        if (name.startsWith(this.prefix) && ((iLastIndexOf = (strSubstring = name.substring(this.prefix.length())).lastIndexOf(47)) <= 0 || z)) {
                            if (z2 && iLastIndexOf != -1) {
                                strSubstring = strSubstring.substring(iLastIndexOf + 1);
                            }
                            uRLVisitor.visit(strSubstring);
                        }
                    }
                }
            } catch (Exception e) {
                if (URLHandler.DEBUG) {
                    System.err.println("icurb jar error: " + e);
                }
            }
        }
    }

    public void guide(URLVisitor uRLVisitor, boolean z) {
        guide(uRLVisitor, z, true);
    }
}
