package com.ibm.icu.impl;

import com.facebook.internal.ServerProtocol;
import com.huawei.hms.framework.common.ContainerUtils;
import com.ibm.icu.impl.locale.BaseLocale;
import com.ibm.icu.util.ULocale;
import com.ibm.icu.util.UResourceBundle;
import com.ibm.icu.util.UResourceBundleIterator;
import com.ibm.icu.util.UResourceTypeMismatchException;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintStream;
import java.net.URL;
import java.security.AccessController;
import java.security.PrivilegedAction;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.EnumMap;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.MissingResourceException;
import java.util.ResourceBundle;
import java.util.Set;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class ICUResourceBundle extends UResourceBundle {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final int ALIAS = 3;
    public static final int ARRAY16 = 9;
    private static final String DEFAULT_TAG = "default";
    private static final String FULL_LOCALE_NAMES_LIST = "fullLocaleNames.lst";
    private static final char HYPHEN = '-';
    private static final String ICUDATA = "ICUDATA";
    private static final String ICU_RESOURCE_INDEX = "res_index";
    protected static final String INSTALLED_LOCALES = "InstalledLocales";
    private static final String LOCALE = "LOCALE";
    public static final String NO_INHERITANCE_MARKER = "∅∅∅";
    public static final int RES_BOGUS = -1;
    private static final char RES_PATH_SEP_CHAR = '/';
    private static final String RES_PATH_SEP_STR = "/";
    public static final int STRING_V2 = 6;
    public static final int TABLE16 = 5;
    public static final int TABLE32 = 4;
    private ICUResourceBundle container;
    protected String key;
    WholeBundle wholeBundle;
    public static final ClassLoader ICU_DATA_CLASS_LOADER = ClassLoaderUtil.getClassLoader(ICUData.class);
    private static CacheBase<String, ICUResourceBundle, Loader> BUNDLE_CACHE = new SoftCache<String, ICUResourceBundle, Loader>() { // from class: com.ibm.icu.impl.ICUResourceBundle.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.ibm.icu.impl.CacheBase
        public ICUResourceBundle createInstance(String str, Loader loader) {
            return loader.load();
        }
    };
    private static final boolean DEBUG = ICUDebug.enabled("localedata");
    private static CacheBase<String, AvailEntry, ClassLoader> GET_AVAILABLE_CACHE = new SoftCache<String, AvailEntry, ClassLoader>() { // from class: com.ibm.icu.impl.ICUResourceBundle.3
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.ibm.icu.impl.CacheBase
        public AvailEntry createInstance(String str, ClassLoader classLoader) {
            return new AvailEntry(str, classLoader);
        }
    };
    private static final Comparator<String[]> COMPARE_FIRST_ELEMENT = new Comparator<String[]>() { // from class: com.ibm.icu.impl.ICUResourceBundle.4
        @Override // java.util.Comparator
        public int compare(String[] strArr, String[] strArr2) {
            return strArr[0].compareTo(strArr2[0]);
        }
    };

    private static final class AvailEntry {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private volatile Set<String> fullNameSet;
        private ClassLoader loader;
        private volatile Locale[] locales;
        private volatile Set<String> nameSet;
        private String prefix;
        private volatile EnumMap<ULocale.AvailableType, ULocale[]> ulocales;

        AvailEntry(String str, ClassLoader classLoader) {
            this.prefix = str;
            this.loader = classLoader;
        }

        Set<String> getFullLocaleNameSet() {
            if (this.fullNameSet == null) {
                synchronized (this) {
                    if (this.fullNameSet == null) {
                        this.fullNameSet = ICUResourceBundle.createFullLocaleNameSet(this.prefix, this.loader);
                    }
                }
            }
            return this.fullNameSet;
        }

        Locale[] getLocaleList(ULocale.AvailableType availableType) {
            if (this.locales == null) {
                getULocaleList(availableType);
                synchronized (this) {
                    if (this.locales == null) {
                        this.locales = ICUResourceBundle.getLocaleList(this.ulocales.get(availableType));
                    }
                }
            }
            return this.locales;
        }

        Set<String> getLocaleNameSet() {
            if (this.nameSet == null) {
                synchronized (this) {
                    if (this.nameSet == null) {
                        this.nameSet = ICUResourceBundle.createLocaleNameSet(this.prefix, this.loader);
                    }
                }
            }
            return this.nameSet;
        }

        ULocale[] getULocaleList(ULocale.AvailableType availableType) {
            if (this.ulocales == null) {
                synchronized (this) {
                    if (this.ulocales == null) {
                        this.ulocales = ICUResourceBundle.createULocaleList(this.prefix, this.loader);
                    }
                }
            }
            return this.ulocales.get(availableType);
        }
    }

    private static final class AvailableLocalesSink extends UResource.Sink {
        EnumMap<ULocale.AvailableType, ULocale[]> output;

        public AvailableLocalesSink(EnumMap<ULocale.AvailableType, ULocale[]> enumMap) {
            this.output = enumMap;
        }

        @Override // com.ibm.icu.impl.UResource.Sink
        public void put(UResource.Key key, UResource.Value value, boolean z) {
            ULocale.AvailableType availableType;
            UResource.Table table = value.getTable();
            for (int i = 0; table.getKeyAndValue(i, key, value); i++) {
                if (key.contentEquals(ICUResourceBundle.INSTALLED_LOCALES)) {
                    availableType = ULocale.AvailableType.DEFAULT;
                } else {
                    if (key.contentEquals("AliasLocales")) {
                        availableType = ULocale.AvailableType.ONLY_LEGACY_ALIASES;
                    }
                }
                UResource.Table table2 = value.getTable();
                ULocale[] uLocaleArr = new ULocale[table2.getSize()];
                for (int i2 = 0; table2.getKeyAndValue(i2, key, value); i2++) {
                    uLocaleArr[i2] = new ULocale(key.toString());
                }
                this.output.put(availableType, uLocaleArr);
            }
        }
    }

    private static abstract class Loader {
        private Loader() {
        }

        abstract ICUResourceBundle load();
    }

    public enum OpenType {
        LOCALE_DEFAULT_ROOT,
        LOCALE_ROOT,
        LOCALE_ONLY,
        DIRECT
    }

    protected static final class WholeBundle {
        String baseName;
        ClassLoader loader;
        String localeID;
        ICUResourceBundleReader reader;
        Set<String> topLevelKeys;
        ULocale ulocale;

        WholeBundle(String str, String str2, ClassLoader classLoader, ICUResourceBundleReader iCUResourceBundleReader) {
            this.baseName = str;
            this.localeID = str2;
            this.ulocale = new ULocale(str2);
            this.loader = classLoader;
            this.reader = iCUResourceBundleReader;
        }
    }

    protected ICUResourceBundle(WholeBundle wholeBundle) {
        this.wholeBundle = wholeBundle;
    }

    protected ICUResourceBundle(ICUResourceBundle iCUResourceBundle, String str) {
        this.key = str;
        this.wholeBundle = iCUResourceBundle.wholeBundle;
        this.container = iCUResourceBundle;
        this.parent = iCUResourceBundle.parent;
    }

    private static final void addBundleBaseNamesFromClassLoader(final String str, final ClassLoader classLoader, final Set<String> set) {
        AccessController.doPrivileged(new PrivilegedAction<Void>() { // from class: com.ibm.icu.impl.ICUResourceBundle.2
            @Override // java.security.PrivilegedAction
            public Void run() {
                try {
                    Enumeration<URL> resources = classLoader.getResources(str);
                    if (resources == null) {
                        return null;
                    }
                    URLHandler.URLVisitor uRLVisitor = new URLHandler.URLVisitor() { // from class: com.ibm.icu.impl.ICUResourceBundle.2.1
                        @Override // com.ibm.icu.impl.URLHandler.URLVisitor
                        public void visit(String str2) {
                            if (str2.endsWith(".res")) {
                                set.add(str2.substring(0, str2.length() - 4));
                            }
                        }
                    };
                    while (resources.hasMoreElements()) {
                        URL urlNextElement = resources.nextElement();
                        URLHandler uRLHandler = URLHandler.get(urlNextElement);
                        if (uRLHandler != null) {
                            uRLHandler.guide(uRLVisitor, false);
                        } else if (ICUResourceBundle.DEBUG) {
                            System.out.println("handler for " + urlNextElement + " is null");
                        }
                    }
                } catch (IOException e) {
                    if (ICUResourceBundle.DEBUG) {
                        System.out.println("ouch: " + e.getMessage());
                    }
                }
                return null;
            }
        });
    }

    private static final void addLocaleIDsFromIndexBundle(String str, ClassLoader classLoader, Set<String> set) {
        try {
            UResourceBundleIterator iterator = ((ICUResourceBundle) ((ICUResourceBundle) UResourceBundle.instantiateBundle(str, ICU_RESOURCE_INDEX, classLoader, true)).get(INSTALLED_LOCALES)).getIterator();
            iterator.reset();
            while (iterator.hasNext()) {
                set.add(iterator.next().getKey());
            }
        } catch (MissingResourceException unused) {
            if (DEBUG) {
                System.out.println("couldn't find " + str + "/res_index.res");
                Thread.dumpStack();
            }
        }
    }

    private static void addLocaleIDsFromListFile(String str, ClassLoader classLoader, Set<String> set) {
        try {
            InputStream resourceAsStream = classLoader.getResourceAsStream(str + FULL_LOCALE_NAMES_LIST);
            if (resourceAsStream == null) {
                return;
            }
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(resourceAsStream, "ASCII"));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        bufferedReader.close();
                        return;
                    } else if (line.length() != 0 && !line.startsWith("#")) {
                        set.add(line);
                    }
                } catch (Throwable th) {
                    bufferedReader.close();
                    throw th;
                }
            }
        } catch (IOException unused) {
        }
    }

    private static int countPathKeys(String str) {
        if (str.isEmpty()) {
            return 0;
        }
        int i = 1;
        for (int i2 = 0; i2 < str.length(); i2++) {
            if (str.charAt(i2) == '/') {
                i++;
            }
        }
        return i;
    }

    public static ICUResourceBundle createBundle(String str, String str2, ClassLoader classLoader) {
        ICUResourceBundleReader reader = ICUResourceBundleReader.getReader(str, str2, classLoader);
        if (reader == null) {
            return null;
        }
        return getBundle(reader, str, str2, classLoader);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Set<String> createFullLocaleNameSet(String str, ClassLoader classLoader) {
        String str2;
        String strSubstring;
        if (str.endsWith(RES_PATH_SEP_STR)) {
            str2 = str;
        } else {
            str2 = str + RES_PATH_SEP_STR;
        }
        HashSet hashSet = new HashSet();
        if (!ICUConfig.get("com.ibm.icu.impl.ICUResourceBundle.skipRuntimeLocaleResourceScan", "false").equalsIgnoreCase(ServerProtocol.DIALOG_RETURN_SCOPES_TRUE)) {
            addBundleBaseNamesFromClassLoader(str2, classLoader, hashSet);
            if (str.startsWith(ICUData.ICU_BASE_NAME)) {
                if (str.length() == 29) {
                    strSubstring = "";
                } else {
                    strSubstring = str.charAt(29) == '/' ? str.substring(30) : null;
                }
                if (strSubstring != null) {
                    ICUBinary.addBaseNamesInFileFolder(strSubstring, ".res", hashSet);
                }
            }
            hashSet.remove(ICU_RESOURCE_INDEX);
            Iterator it = hashSet.iterator();
            while (it.hasNext()) {
                String str3 = (String) it.next();
                if (str3.length() == 1 || str3.length() > 3) {
                    if (str3.indexOf(95) < 0) {
                        it.remove();
                    }
                }
            }
        }
        if (hashSet.isEmpty()) {
            if (DEBUG) {
                System.out.println("unable to enumerate data files in " + str);
            }
            addLocaleIDsFromListFile(str2, classLoader, hashSet);
        }
        if (hashSet.isEmpty()) {
            addLocaleIDsFromIndexBundle(str, classLoader, hashSet);
        }
        hashSet.remove("root");
        hashSet.add(ULocale.ROOT.toString());
        return Collections.unmodifiableSet(hashSet);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Set<String> createLocaleNameSet(String str, ClassLoader classLoader) {
        HashSet hashSet = new HashSet();
        addLocaleIDsFromIndexBundle(str, classLoader, hashSet);
        return Collections.unmodifiableSet(hashSet);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final EnumMap<ULocale.AvailableType, ULocale[]> createULocaleList(String str, ClassLoader classLoader) {
        ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) UResourceBundle.instantiateBundle(str, ICU_RESOURCE_INDEX, classLoader, true);
        EnumMap<ULocale.AvailableType, ULocale[]> enumMap = new EnumMap<>(ULocale.AvailableType.class);
        iCUResourceBundle.getAllItemsWithFallback("", new AvailableLocalesSink(enumMap));
        return enumMap;
    }

    private static final ICUResourceBundle findResourceWithFallback(String str, UResourceBundle uResourceBundle, UResourceBundle uResourceBundle2) {
        if (str.length() == 0) {
            return null;
        }
        ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) uResourceBundle;
        int resDepth = iCUResourceBundle.getResDepth();
        int iCountPathKeys = countPathKeys(str);
        String[] strArr = new String[resDepth + iCountPathKeys];
        getResPathKeys(str, iCountPathKeys, strArr, resDepth);
        return findResourceWithFallback(strArr, resDepth, iCUResourceBundle, uResourceBundle2);
    }

    private static final ICUResourceBundle findResourceWithFallback(String[] strArr, int i, ICUResourceBundle iCUResourceBundle, UResourceBundle uResourceBundle) {
        if (uResourceBundle == null) {
            uResourceBundle = iCUResourceBundle;
        }
        while (true) {
            int i2 = i + 1;
            ICUResourceBundle iCUResourceBundle2 = (ICUResourceBundle) iCUResourceBundle.handleGet(strArr[i], null, uResourceBundle);
            if (iCUResourceBundle2 == null) {
                ICUResourceBundle iCUResourceBundleM316getParent = iCUResourceBundle.m316getParent();
                if (iCUResourceBundleM316getParent == null) {
                    return null;
                }
                int resDepth = iCUResourceBundle.getResDepth();
                if (i != resDepth) {
                    String[] strArr2 = new String[(strArr.length - i) + resDepth];
                    System.arraycopy(strArr, i, strArr2, resDepth, strArr.length - i);
                    strArr = strArr2;
                }
                iCUResourceBundle.getResPathKeys(strArr, resDepth);
                i = 0;
                iCUResourceBundle = iCUResourceBundleM316getParent;
            } else {
                if (i2 == strArr.length) {
                    return iCUResourceBundle2;
                }
                i = i2;
                iCUResourceBundle = iCUResourceBundle2;
            }
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.UResourceTypeMismatchException */
    /* JADX WARN: Code duplicated, block: B:28:0x0065  */
    /* JADX WARN: Code duplicated, block: B:30:0x006c  */
    /* JADX WARN: Code duplicated, block: B:31:0x0076  */
    /* JADX WARN: Code duplicated, block: B:35:0x007c  */
    /* JADX WARN: Code duplicated, block: B:37:0x0081  */
    /* JADX WARN: Code duplicated, block: B:39:0x0087 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:40:0x0088  */
    /* JADX WARN: Code duplicated, block: B:42:0x0090 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:54:0x007a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x00b3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x009c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x0062 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x0092 A[SYNTHETIC] */
    private static final String findStringWithFallback(String str, UResourceBundle uResourceBundle, UResourceBundle uResourceBundle2) throws UResourceTypeMismatchException {
        ICUResourceBundleReader.Container array;
        String str2;
        int resource;
        ICUResourceBundle aliasedResource;
        String string;
        ICUResourceBundleReader iCUResourceBundleReader;
        int resDepth;
        if (str.length() == 0 || !(uResourceBundle instanceof ICUResourceBundleImpl.ResourceContainer)) {
            return null;
        }
        UResourceBundle uResourceBundle3 = uResourceBundle2 == null ? uResourceBundle : uResourceBundle2;
        ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) uResourceBundle;
        ICUResourceBundleReader iCUResourceBundleReader2 = iCUResourceBundle.wholeBundle.reader;
        int resDepth2 = iCUResourceBundle.getResDepth();
        int iCountPathKeys = countPathKeys(str);
        String[] strArr = new String[resDepth2 + iCountPathKeys];
        getResPathKeys(str, iCountPathKeys, strArr, resDepth2);
        int i = -1;
        ICUResourceBundle iCUResourceBundle2 = iCUResourceBundle;
        while (true) {
            int i2 = resDepth2;
            while (true) {
                if (i != -1) {
                    int iRES_GET_TYPE = ICUResourceBundleReader.RES_GET_TYPE(i);
                    if (ICUResourceBundleReader.URES_IS_TABLE(iRES_GET_TYPE)) {
                        array = iCUResourceBundleReader2.getTable(i);
                    } else if (ICUResourceBundleReader.URES_IS_ARRAY(iRES_GET_TYPE)) {
                        array = iCUResourceBundleReader2.getArray(i);
                    } else {
                        i = -1;
                    }
                    ICUResourceBundleReader.Container container = array;
                    resDepth2++;
                    str2 = strArr[resDepth2];
                    resource = container.getResource(iCUResourceBundleReader2, str2);
                    if (resource == -1) {
                        i = resource;
                    } else {
                        if (ICUResourceBundleReader.RES_GET_TYPE(resource) == 3) {
                            iCUResourceBundle2.getResPathKeys(strArr, i2);
                            aliasedResource = getAliasedResource(iCUResourceBundle2, strArr, resDepth2, str2, resource, null, uResourceBundle3);
                        } else {
                            aliasedResource = null;
                        }
                        if (resDepth2 == strArr.length) {
                            if (aliasedResource != null) {
                                return aliasedResource.getString();
                            }
                            string = iCUResourceBundleReader2.getString(resource);
                            if (string != null) {
                                return string;
                            }
                            throw new UResourceTypeMismatchException("");
                        }
                        if (aliasedResource != null) {
                            iCUResourceBundleReader = aliasedResource.wholeBundle.reader;
                            resDepth = aliasedResource.getResDepth();
                            if (resDepth2 != resDepth) {
                                String[] strArr2 = new String[(strArr.length - resDepth2) + resDepth];
                                System.arraycopy(strArr, resDepth2, strArr2, resDepth, strArr.length - resDepth2);
                                i = -1;
                                strArr = strArr2;
                                iCUResourceBundle2 = aliasedResource;
                                resDepth2 = resDepth;
                            } else {
                                iCUResourceBundleReader2 = iCUResourceBundleReader;
                                i2 = resDepth;
                                iCUResourceBundle2 = aliasedResource;
                                i = -1;
                            }
                        } else {
                            i = resource;
                        }
                    }
                    iCUResourceBundleReader2 = iCUResourceBundleReader;
                } else {
                    int type = iCUResourceBundle2.getType();
                    if (type == 2 || type == 8) {
                        array = ((ICUResourceBundleImpl.ResourceContainer) iCUResourceBundle2).value;
                        ICUResourceBundleReader.Container container2 = array;
                        resDepth2++;
                        str2 = strArr[resDepth2];
                        resource = container2.getResource(iCUResourceBundleReader2, str2);
                        if (resource == -1) {
                            i = resource;
                        } else {
                            if (ICUResourceBundleReader.RES_GET_TYPE(resource) == 3) {
                                iCUResourceBundle2.getResPathKeys(strArr, i2);
                                aliasedResource = getAliasedResource(iCUResourceBundle2, strArr, resDepth2, str2, resource, null, uResourceBundle3);
                            } else {
                                aliasedResource = null;
                            }
                            if (resDepth2 == strArr.length) {
                                if (aliasedResource != null) {
                                    return aliasedResource.getString();
                                }
                                string = iCUResourceBundleReader2.getString(resource);
                                if (string != null) {
                                    return string;
                                }
                                throw new UResourceTypeMismatchException("");
                            }
                            if (aliasedResource != null) {
                                iCUResourceBundleReader = aliasedResource.wholeBundle.reader;
                                resDepth = aliasedResource.getResDepth();
                                if (resDepth2 != resDepth) {
                                    String[] strArr3 = new String[(strArr.length - resDepth2) + resDepth];
                                    System.arraycopy(strArr, resDepth2, strArr3, resDepth, strArr.length - resDepth2);
                                    i = -1;
                                    strArr = strArr3;
                                    iCUResourceBundle2 = aliasedResource;
                                    resDepth2 = resDepth;
                                } else {
                                    iCUResourceBundleReader2 = iCUResourceBundleReader;
                                    i2 = resDepth;
                                    iCUResourceBundle2 = aliasedResource;
                                    i = -1;
                                }
                            } else {
                                i = resource;
                            }
                        }
                        iCUResourceBundleReader2 = iCUResourceBundleReader;
                    }
                }
                ICUResourceBundle iCUResourceBundleM316getParent = iCUResourceBundle2.m316getParent();
                if (iCUResourceBundleM316getParent == null) {
                    return null;
                }
                iCUResourceBundle2.getResPathKeys(strArr, i2);
                iCUResourceBundleReader = iCUResourceBundleM316getParent.wholeBundle.reader;
                resDepth2 = 0;
                iCUResourceBundle2 = iCUResourceBundleM316getParent;
                iCUResourceBundleReader2 = iCUResourceBundleReader;
            }
        }
    }

    protected static ICUResourceBundle getAliasedResource(ICUResourceBundle iCUResourceBundle, String[] strArr, int i, String str, int i2, HashMap<String, String> map, UResourceBundle uResourceBundle) {
        WholeBundle wholeBundle = iCUResourceBundle.wholeBundle;
        ClassLoader classLoader = wholeBundle.loader;
        String alias = wholeBundle.reader.getAlias(i2);
        String str2 = wholeBundle.baseName;
        int resDepth = iCUResourceBundle.getResDepth();
        String[] strArr2 = new String[resDepth + 1];
        iCUResourceBundle.getResPathKeys(strArr2, resDepth);
        strArr2[resDepth] = str;
        return getAliasedResource(alias, classLoader, str2, strArr, i, strArr2, map, uResourceBundle);
    }

    protected static ICUResourceBundle getAliasedResource(String str, ClassLoader classLoader, String str2, String[] strArr, int i, String[] strArr2, HashMap<String, String> map, UResourceBundle uResourceBundle) {
        String strSubstring;
        String strSubstring2;
        String strSubstring3;
        int length;
        String[] strArr3;
        int iIndexOf;
        HashMap<String, String> map2 = map == null ? new HashMap<>() : map;
        if (map2.get(str) != null) {
            throw new IllegalArgumentException("Circular references in the resource bundles");
        }
        map2.put(str, "");
        ICUResourceBundle iCUResourceBundleFindResourceWithFallback = null;
        if (str.indexOf(47) == 0) {
            int iIndexOf2 = str.indexOf(47, 1);
            int i2 = iIndexOf2 + 1;
            int iIndexOf3 = str.indexOf(47, i2);
            strSubstring3 = str.substring(1, iIndexOf2);
            if (iIndexOf3 < 0) {
                strSubstring = str.substring(i2);
                strSubstring2 = null;
            } else {
                String strSubstring4 = str.substring(i2, iIndexOf3);
                strSubstring2 = str.substring(iIndexOf3 + 1, str.length());
                strSubstring = strSubstring4;
            }
            if (strSubstring3.equals(ICUDATA)) {
                classLoader = ICU_DATA_CLASS_LOADER;
                strSubstring3 = ICUData.ICU_BASE_NAME;
            } else if (strSubstring3.indexOf(ICUDATA) > -1 && (iIndexOf = strSubstring3.indexOf(45)) > -1) {
                strSubstring3 = "com/ibm/icu/impl/data/icudata/" + strSubstring3.substring(iIndexOf + 1, strSubstring3.length());
                classLoader = ICU_DATA_CLASS_LOADER;
            }
        } else {
            int iIndexOf4 = str.indexOf(47);
            if (iIndexOf4 != -1) {
                String strSubstring5 = str.substring(0, iIndexOf4);
                strSubstring2 = str.substring(iIndexOf4 + 1);
                strSubstring = strSubstring5;
            } else {
                strSubstring = str;
                strSubstring2 = null;
            }
            strSubstring3 = str2;
        }
        if (strSubstring3.equals(LOCALE)) {
            String strSubstring6 = str.substring(8, str.length());
            ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) uResourceBundle;
            while (true) {
                ICUResourceBundle iCUResourceBundle2 = iCUResourceBundle.container;
                if (iCUResourceBundle2 == null) {
                    break;
                }
                iCUResourceBundle = iCUResourceBundle2;
            }
            iCUResourceBundleFindResourceWithFallback = findResourceWithFallback(strSubstring6, iCUResourceBundle, null);
        } else {
            ICUResourceBundle bundleInstance = getBundleInstance(strSubstring3, strSubstring, classLoader, false);
            if (strSubstring2 != null) {
                length = countPathKeys(strSubstring2);
                if (length > 0) {
                    strArr3 = new String[length];
                    getResPathKeys(strSubstring2, length, strArr3, 0);
                } else {
                    strArr3 = strArr;
                }
            } else if (strArr != null) {
                strArr3 = strArr;
                length = i;
            } else {
                length = strArr2.length;
                strArr3 = strArr2;
            }
            if (length > 0) {
                iCUResourceBundleFindResourceWithFallback = bundleInstance;
                for (int i3 = 0; iCUResourceBundleFindResourceWithFallback != null && i3 < length; i3++) {
                    iCUResourceBundleFindResourceWithFallback = iCUResourceBundleFindResourceWithFallback.get(strArr3[i3], map2, uResourceBundle);
                }
            }
        }
        if (iCUResourceBundleFindResourceWithFallback != null) {
            return iCUResourceBundleFindResourceWithFallback;
        }
        throw new MissingResourceException(strSubstring, str2, strArr2[strArr2.length - 1]);
    }

    private void getAllItemsWithFallback(UResource.Key key, ICUResourceBundleReader.ReaderValue readerValue, UResource.Sink sink, UResourceBundle uResourceBundle) {
        ICUResourceBundleImpl iCUResourceBundleImpl = (ICUResourceBundleImpl) this;
        readerValue.reader = iCUResourceBundleImpl.wholeBundle.reader;
        readerValue.res = iCUResourceBundleImpl.getResource();
        String str = this.key;
        if (str == null) {
            str = "";
        }
        key.setString(str);
        sink.put(key, readerValue, this.parent == null);
        if (this.parent != null) {
            ICUResourceBundle iCUResourceBundleFindResourceWithFallback = (ICUResourceBundle) this.parent;
            int resDepth = getResDepth();
            if (resDepth != 0) {
                String[] strArr = new String[resDepth];
                getResPathKeys(strArr, resDepth);
                iCUResourceBundleFindResourceWithFallback = findResourceWithFallback(strArr, 0, iCUResourceBundleFindResourceWithFallback, uResourceBundle);
            }
            if (iCUResourceBundleFindResourceWithFallback != null) {
                iCUResourceBundleFindResourceWithFallback.getAllItemsWithFallback(key, readerValue, sink, uResourceBundle);
            }
        }
    }

    private static AvailEntry getAvailEntry(String str, ClassLoader classLoader) {
        return GET_AVAILABLE_CACHE.getInstance(str, classLoader);
    }

    public static Set<String> getAvailableLocaleNameSet() {
        return getAvailableLocaleNameSet(ICUData.ICU_BASE_NAME, ICU_DATA_CLASS_LOADER);
    }

    public static Set<String> getAvailableLocaleNameSet(String str, ClassLoader classLoader) {
        return getAvailEntry(str, classLoader).getLocaleNameSet();
    }

    public static final Locale[] getAvailableLocales() {
        return getAvailableLocales(ICUData.ICU_BASE_NAME, ICU_DATA_CLASS_LOADER, ULocale.AvailableType.DEFAULT);
    }

    public static final Locale[] getAvailableLocales(ULocale.AvailableType availableType) {
        return getAvailableLocales(ICUData.ICU_BASE_NAME, ICU_DATA_CLASS_LOADER, availableType);
    }

    public static final Locale[] getAvailableLocales(String str, ClassLoader classLoader) {
        return getAvailableLocales(str, classLoader, ULocale.AvailableType.DEFAULT);
    }

    public static final Locale[] getAvailableLocales(String str, ClassLoader classLoader, ULocale.AvailableType availableType) {
        return getAvailEntry(str, classLoader).getLocaleList(availableType);
    }

    public static final ULocale[] getAvailableULocales() {
        return getAvailableULocales(ICUData.ICU_BASE_NAME, ICU_DATA_CLASS_LOADER, ULocale.AvailableType.DEFAULT);
    }

    public static final ULocale[] getAvailableULocales(ULocale.AvailableType availableType) {
        return getAvailableULocales(ICUData.ICU_BASE_NAME, ICU_DATA_CLASS_LOADER, availableType);
    }

    public static final ULocale[] getAvailableULocales(String str, ClassLoader classLoader) {
        return getAvailableULocales(str, classLoader, ULocale.AvailableType.DEFAULT);
    }

    public static final ULocale[] getAvailableULocales(String str, ClassLoader classLoader, ULocale.AvailableType availableType) {
        return getAvailEntry(str, classLoader).getULocaleList(availableType);
    }

    private static ICUResourceBundle getBundle(ICUResourceBundleReader iCUResourceBundleReader, String str, String str2, ClassLoader classLoader) {
        int rootResource = iCUResourceBundleReader.getRootResource();
        if (!ICUResourceBundleReader.URES_IS_TABLE(ICUResourceBundleReader.RES_GET_TYPE(rootResource))) {
            throw new IllegalStateException("Invalid format error");
        }
        ICUResourceBundleImpl.ResourceTable resourceTable = new ICUResourceBundleImpl.ResourceTable(new WholeBundle(str, str2, classLoader, iCUResourceBundleReader), rootResource);
        String strFindString = resourceTable.findString("%%ALIAS");
        return strFindString != null ? (ICUResourceBundle) UResourceBundle.getBundleInstance(str, strFindString) : resourceTable;
    }

    public static ICUResourceBundle getBundleInstance(String str, ULocale uLocale, OpenType openType) {
        if (uLocale == null) {
            uLocale = ULocale.getDefault();
        }
        return getBundleInstance(str, uLocale.getBaseName(), ICU_DATA_CLASS_LOADER, openType);
    }

    public static ICUResourceBundle getBundleInstance(String str, String str2, ClassLoader classLoader, OpenType openType) {
        if (str == null) {
            str = ICUData.ICU_BASE_NAME;
        }
        String str3 = str;
        String baseName = ULocale.getBaseName(str2);
        ICUResourceBundle iCUResourceBundleInstantiateBundle = openType == OpenType.LOCALE_DEFAULT_ROOT ? instantiateBundle(str3, baseName, null, ULocale.getDefault().getBaseName(), classLoader, openType) : instantiateBundle(str3, baseName, null, null, classLoader, openType);
        if (iCUResourceBundleInstantiateBundle != null) {
            return iCUResourceBundleInstantiateBundle;
        }
        throw new MissingResourceException("Could not find the bundle " + str3 + RES_PATH_SEP_STR + baseName + ".res", "", "");
    }

    public static ICUResourceBundle getBundleInstance(String str, String str2, ClassLoader classLoader, boolean z) {
        return getBundleInstance(str, str2, classLoader, z ? OpenType.DIRECT : OpenType.LOCALE_DEFAULT_ROOT);
    }

    private static String getDefaultScript(String str, String str2) {
        String str3 = LocaleFallbackData.DEFAULT_SCRIPT_TABLE.get(str + BaseLocale.SEP + str2);
        if (str3 == null) {
            str3 = LocaleFallbackData.DEFAULT_SCRIPT_TABLE.get(str);
        }
        return str3 == null ? "Latn" : str3;
    }

    private static String getExplicitParent(String str) {
        return LocaleFallbackData.PARENT_LOCALE_TABLE.get(str);
    }

    public static Set<String> getFullLocaleNameSet() {
        return getFullLocaleNameSet(ICUData.ICU_BASE_NAME, ICU_DATA_CLASS_LOADER);
    }

    public static Set<String> getFullLocaleNameSet(String str, ClassLoader classLoader) {
        return getAvailEntry(str, classLoader).getFullLocaleNameSet();
    }

    public static final ULocale getFunctionalEquivalent(String str, ClassLoader classLoader, String str2, String str3, ULocale uLocale, boolean[] zArr, boolean z) {
        boolean z2;
        String keywordValue = uLocale.getKeywordValue(str3);
        String baseName = uLocale.getBaseName();
        ULocale uLocale2 = new ULocale(baseName);
        int i = 0;
        if (keywordValue == null || keywordValue.length() == 0 || keywordValue.equals("default")) {
            keywordValue = "";
            z2 = true;
        } else {
            z2 = false;
        }
        ICUResourceBundle iCUResourceBundleM316getParent = (ICUResourceBundle) UResourceBundle.getBundleInstance(str, uLocale2);
        if (zArr != null) {
            zArr[0] = false;
            for (ULocale uLocale3 : getAvailEntry(str, classLoader).getULocaleList(ULocale.AvailableType.DEFAULT)) {
                if (uLocale2.equals(uLocale3)) {
                    zArr[0] = true;
                    break;
                }
            }
        }
        ULocale uLocale4 = null;
        String string = null;
        int i2 = 0;
        do {
            try {
                string = ((ICUResourceBundle) iCUResourceBundleM316getParent.get(str2)).getString("default");
                if (z2) {
                    z2 = false;
                    keywordValue = string;
                }
                uLocale4 = iCUResourceBundleM316getParent.getULocale();
            } catch (MissingResourceException unused) {
            }
            if (uLocale4 == null) {
                iCUResourceBundleM316getParent = iCUResourceBundleM316getParent.m316getParent();
                i2++;
            }
            if (iCUResourceBundleM316getParent == null) {
                break;
            }
        } while (uLocale4 == null);
        ICUResourceBundle iCUResourceBundleM316getParent2 = (ICUResourceBundle) UResourceBundle.getBundleInstance(str, new ULocale(baseName));
        ULocale uLocale5 = null;
        int i3 = 0;
        do {
            try {
                ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) iCUResourceBundleM316getParent2.get(str2);
                iCUResourceBundle.get(keywordValue);
                uLocale5 = iCUResourceBundle.getULocale();
                if (uLocale5 != null && i3 > i2) {
                    string = iCUResourceBundle.getString("default");
                    iCUResourceBundleM316getParent2.getULocale();
                    i2 = i3;
                }
            } catch (MissingResourceException unused2) {
            }
            if (uLocale5 == null) {
                iCUResourceBundleM316getParent2 = iCUResourceBundleM316getParent2.m316getParent();
                i3++;
            }
            if (iCUResourceBundleM316getParent2 == null) {
                break;
            }
        } while (uLocale5 == null);
        if (uLocale5 == null && string != null && !string.equals(keywordValue)) {
            ICUResourceBundle iCUResourceBundleM316getParent3 = (ICUResourceBundle) UResourceBundle.getBundleInstance(str, new ULocale(baseName));
            String string2 = string;
            do {
                try {
                    ICUResourceBundle iCUResourceBundle2 = (ICUResourceBundle) iCUResourceBundleM316getParent3.get(str2);
                    ICUResourceBundle iCUResourceBundle3 = (ICUResourceBundle) iCUResourceBundle2.get(string);
                    uLocale5 = iCUResourceBundleM316getParent3.getULocale();
                    if (!uLocale5.getBaseName().equals(iCUResourceBundle3.getULocale().getBaseName())) {
                        uLocale5 = null;
                    }
                    if (uLocale5 != null && i > i2) {
                        string2 = iCUResourceBundle2.getString("default");
                        iCUResourceBundleM316getParent3.getULocale();
                        i2 = i;
                    }
                } catch (MissingResourceException unused3) {
                }
                if (uLocale5 == null) {
                    iCUResourceBundleM316getParent3 = iCUResourceBundleM316getParent3.m316getParent();
                    i++;
                }
                if (iCUResourceBundleM316getParent3 == null) {
                    break;
                }
            } while (uLocale5 == null);
            i3 = i;
            keywordValue = string;
            string = string2;
        }
        if (uLocale5 == null) {
            throw new MissingResourceException("Could not find locale containing requested or default keyword.", str, str3 + ContainerUtils.KEY_VALUE_DELIMITER + keywordValue);
        }
        if (z && string.equals(keywordValue) && i3 <= i2) {
            return uLocale5;
        }
        return new ULocale(uLocale5.getBaseName() + "@" + str3 + ContainerUtils.KEY_VALUE_DELIMITER + keywordValue);
    }

    public static final String[] getKeywordValues(String str, String str2) {
        HashSet hashSet = new HashSet();
        for (ULocale uLocale : getAvailEntry(str, ICU_DATA_CLASS_LOADER).getULocaleList(ULocale.AvailableType.DEFAULT)) {
            try {
                ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) UResourceBundle.getBundleInstance(str, uLocale).getObject(str2);
                Enumeration keys = iCUResourceBundle.getKeys();
                while (keys.hasMoreElements()) {
                    String str3 = (String) keys.nextElement();
                    if (!"default".equals(str3) && !str3.startsWith("private-")) {
                        hashSet.add(str3);
                    }
                }
            } catch (Throwable unused) {
            }
        }
        return (String[]) hashSet.toArray(new String[0]);
    }

    public static final Locale[] getLocaleList(ULocale[] uLocaleArr) {
        ArrayList arrayList = new ArrayList(uLocaleArr.length);
        HashSet hashSet = new HashSet();
        for (ULocale uLocale : uLocaleArr) {
            Locale locale = uLocale.toLocale();
            if (!hashSet.contains(locale)) {
                arrayList.add(locale);
                hashSet.add(locale);
            }
        }
        return (Locale[]) arrayList.toArray(new Locale[arrayList.size()]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean getNoFallback() {
        return this.wholeBundle.reader.getNoFallback();
    }

    public static String getParentLocaleID(String str, String str2, OpenType openType) {
        String explicitParent;
        if (str.endsWith(BaseLocale.SEP) || !ULocale.getVariant(str).isEmpty()) {
            int iLastIndexOf = str.lastIndexOf(95);
            if (iLastIndexOf >= 0) {
                return str.substring(0, iLastIndexOf);
            }
            return null;
        }
        ULocale uLocale = new ULocale(str);
        String language = uLocale.getLanguage();
        String script = uLocale.getScript();
        String country = uLocale.getCountry();
        if (openType == OpenType.LOCALE_DEFAULT_ROOT && (explicitParent = getExplicitParent(str)) != null) {
            if (explicitParent.equals("root")) {
                return null;
            }
            return explicitParent;
        }
        if (!script.isEmpty() && !country.isEmpty()) {
            if (getDefaultScript(language, country).equals(script)) {
                return language + BaseLocale.SEP + country;
            }
            return language + BaseLocale.SEP + script;
        }
        if (country.isEmpty()) {
            if (script.isEmpty()) {
                return null;
            }
            if (openType != OpenType.LOCALE_DEFAULT_ROOT || getDefaultScript(language, null).equals(script)) {
                return language;
            }
            return null;
        }
        String script2 = ULocale.getScript(str2);
        if (script2.isEmpty()) {
            return language + BaseLocale.SEP + getDefaultScript(language, country);
        }
        return language + BaseLocale.SEP + script2;
    }

    private int getResDepth() {
        ICUResourceBundle iCUResourceBundle = this.container;
        if (iCUResourceBundle == null) {
            return 0;
        }
        return iCUResourceBundle.getResDepth() + 1;
    }

    private static void getResPathKeys(String str, int i, String[] strArr, int i2) {
        if (i == 0) {
            return;
        }
        if (i == 1) {
            strArr[i2] = str;
            return;
        }
        int i3 = 0;
        while (true) {
            int iIndexOf = str.indexOf(47, i3);
            int i4 = i2 + 1;
            strArr[i2] = str.substring(i3, iIndexOf);
            if (i == 2) {
                strArr[i4] = str.substring(iIndexOf + 1);
                return;
            } else {
                i3 = iIndexOf + 1;
                i--;
                i2 = i4;
            }
        }
    }

    private void getResPathKeys(String[] strArr, int i) {
        ICUResourceBundle iCUResourceBundle = this;
        while (i > 0) {
            i--;
            strArr[i] = iCUResourceBundle.key;
            iCUResourceBundle = iCUResourceBundle.container;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ICUResourceBundle instantiateBundle(final String str, final String str2, final String str3, final String str4, final ClassLoader classLoader, final OpenType openType) {
        StringBuilder sb;
        final String fullName = ICUResourceBundleReader.getFullName(str, str2);
        char cOrdinal = (char) (openType.ordinal() + 48);
        if (openType != OpenType.LOCALE_DEFAULT_ROOT) {
            sb = new StringBuilder();
            sb.append(fullName);
            sb.append('#');
            sb.append(cOrdinal);
        } else {
            sb = new StringBuilder();
            sb.append(fullName);
            sb.append('#');
            sb.append(cOrdinal);
            sb.append('#');
            sb.append(str4);
        }
        return BUNDLE_CACHE.getInstance(sb.toString(), new Loader() { // from class: com.ibm.icu.impl.ICUResourceBundle.5
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super();
            }

            @Override // com.ibm.icu.impl.ICUResourceBundle.Loader
            public ICUResourceBundle load() {
                UResourceBundle uResourceBundleInstantiateBundle;
                if (ICUResourceBundle.DEBUG) {
                    System.out.println("Creating " + fullName);
                }
                String str5 = str.indexOf(46) == -1 ? "root" : "";
                String str6 = str2.isEmpty() ? str5 : str2;
                ICUResourceBundle iCUResourceBundleCreateBundle = ICUResourceBundle.createBundle(str, str6, classLoader);
                if (ICUResourceBundle.DEBUG) {
                    PrintStream printStream = System.out;
                    StringBuilder sb2 = new StringBuilder("The bundle created is: ");
                    sb2.append(iCUResourceBundleCreateBundle);
                    sb2.append(" and openType=");
                    sb2.append(openType);
                    sb2.append(" and bundle.getNoFallback=");
                    sb2.append(iCUResourceBundleCreateBundle != null && iCUResourceBundleCreateBundle.getNoFallback());
                    printStream.println(sb2.toString());
                }
                if (openType != OpenType.DIRECT && (iCUResourceBundleCreateBundle == null || !iCUResourceBundleCreateBundle.getNoFallback())) {
                    if (iCUResourceBundleCreateBundle == null) {
                        OpenType openType2 = openType;
                        if (openType2 == OpenType.LOCALE_DEFAULT_ROOT && str6.equals(str4)) {
                            openType2 = OpenType.LOCALE_ROOT;
                        }
                        OpenType openType3 = openType2;
                        String str7 = str3;
                        String str8 = str7 != null ? str7 : str6;
                        String parentLocaleID = ICUResourceBundle.getParentLocaleID(str6, str8, openType);
                        if (parentLocaleID != null) {
                            return ICUResourceBundle.instantiateBundle(str, parentLocaleID, str8, str4, classLoader, openType3);
                        }
                        if (openType3 == OpenType.LOCALE_DEFAULT_ROOT && !ICUResourceBundle.localeIDStartsWithLangSubtag(str4, str6)) {
                            String str9 = str;
                            String str10 = str4;
                            return ICUResourceBundle.instantiateBundle(str9, str10, null, str10, classLoader, openType3);
                        }
                        if (openType3 != OpenType.LOCALE_ONLY && !str5.isEmpty()) {
                            return ICUResourceBundle.createBundle(str, str5, classLoader);
                        }
                    } else {
                        String localeID = iCUResourceBundleCreateBundle.getLocaleID();
                        int iLastIndexOf = localeID.lastIndexOf(95);
                        String strFindString = ((ICUResourceBundleImpl.ResourceTable) iCUResourceBundleCreateBundle).findString("%%Parent");
                        if (strFindString != null) {
                            uResourceBundleInstantiateBundle = ICUResourceBundle.instantiateBundle(str, strFindString, null, str4, classLoader, openType);
                        } else if (iLastIndexOf != -1) {
                            uResourceBundleInstantiateBundle = ICUResourceBundle.instantiateBundle(str, localeID.substring(0, iLastIndexOf), null, str4, classLoader, openType);
                        } else {
                            uResourceBundleInstantiateBundle = !localeID.equals(str5) ? ICUResourceBundle.instantiateBundle(str, str5, null, str4, classLoader, openType) : null;
                        }
                        if (!iCUResourceBundleCreateBundle.equals(uResourceBundleInstantiateBundle)) {
                            iCUResourceBundleCreateBundle.setParent(uResourceBundleInstantiateBundle);
                        }
                    }
                }
                return iCUResourceBundleCreateBundle;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean localeIDStartsWithLangSubtag(String str, String str2) {
        if (str.startsWith(str2)) {
            return str.length() == str2.length() || str.charAt(str2.length()) == '_';
        }
        return false;
    }

    public ICUResourceBundle at(int i) {
        return (ICUResourceBundle) handleGet(i, null, this);
    }

    public ICUResourceBundle at(String str) {
        if (this instanceof ICUResourceBundleImpl.ResourceTable) {
            return (ICUResourceBundle) handleGet(str, null, this);
        }
        return null;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ICUResourceBundle)) {
            return false;
        }
        ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) obj;
        return getBaseName().equals(iCUResourceBundle.getBaseName()) && getLocaleID().equals(iCUResourceBundle.getLocaleID());
    }

    public String findStringWithFallback(String str) {
        return findStringWithFallback(str, this, null);
    }

    /* JADX INFO: renamed from: findTopLevel, reason: merged with bridge method [inline-methods] */
    public ICUResourceBundle m314findTopLevel(int i) {
        return (ICUResourceBundle) super.findTopLevel(i);
    }

    /* JADX INFO: renamed from: findTopLevel, reason: merged with bridge method [inline-methods] */
    public ICUResourceBundle m315findTopLevel(String str) {
        return (ICUResourceBundle) super.findTopLevel(str);
    }

    public ICUResourceBundle findWithFallback(String str) {
        return findResourceWithFallback(str, this, null);
    }

    ICUResourceBundle get(String str, HashMap<String, String> map, UResourceBundle uResourceBundle) {
        ICUResourceBundle iCUResourceBundle = (ICUResourceBundle) handleGet(str, map, uResourceBundle);
        if (iCUResourceBundle != null) {
            return iCUResourceBundle;
        }
        ICUResourceBundle iCUResourceBundleM316getParent = m316getParent();
        if (iCUResourceBundleM316getParent != null) {
            iCUResourceBundleM316getParent = iCUResourceBundleM316getParent.get(str, map, uResourceBundle);
        }
        if (iCUResourceBundleM316getParent != null) {
            return iCUResourceBundleM316getParent;
        }
        throw new MissingResourceException("Can't find resource for bundle " + ICUResourceBundleReader.getFullName(getBaseName(), getLocaleID()) + ", key " + str, getClass().getName(), str);
    }

    public void getAllChildrenWithFallback(String str, final UResource.Sink sink) throws MissingResourceException {
        getAllItemsWithFallback(str, new UResource.Sink() { // from class: com.ibm.icu.impl.ICUResourceBundle.1AllChildrenSink
            @Override // com.ibm.icu.impl.UResource.Sink
            public void put(UResource.Key key, UResource.Value value, boolean z) {
                UResource.Table table = value.getTable();
                for (int i = 0; table.getKeyAndValue(i, key, value); i++) {
                    if (value.getType() == 3) {
                        String aliasString = value.getAliasString();
                        ICUResourceBundle aliasedResource = ICUResourceBundle.getAliasedResource(aliasString, ICUResourceBundle.this.wholeBundle.loader, "", null, 0, null, null, ICUResourceBundle.this);
                        ICUResourceBundleImpl iCUResourceBundleImpl = (ICUResourceBundleImpl) aliasedResource;
                        ICUResourceBundleReader.ReaderValue readerValue = new ICUResourceBundleReader.ReaderValue();
                        readerValue.reader = iCUResourceBundleImpl.wholeBundle.reader;
                        readerValue.res = iCUResourceBundleImpl.getResource();
                        if (readerValue.getType() != 2) {
                            sink.put(key, readerValue, z);
                        } else {
                            String strSubstring = aliasString.substring(8);
                            sink.put(key.m327clone(), readerValue, z);
                            int type = 2;
                            while (type == 2 && aliasedResource.m316getParent() != null) {
                                ICUResourceBundle iCUResourceBundleFindWithFallback = aliasedResource.m316getParent().findWithFallback(strSubstring);
                                if (iCUResourceBundleFindWithFallback.key.equals(aliasedResource.key)) {
                                    aliasedResource = iCUResourceBundleFindWithFallback;
                                } else {
                                    String str2 = strSubstring.substring(0, strSubstring.lastIndexOf(47)) + ICUResourceBundle.RES_PATH_SEP_STR + iCUResourceBundleFindWithFallback.key;
                                    strSubstring = str2;
                                    aliasedResource = ICUResourceBundle.this.findWithFallback(str2);
                                }
                                ICUResourceBundleImpl iCUResourceBundleImpl2 = (ICUResourceBundleImpl) aliasedResource;
                                ICUResourceBundleReader.ReaderValue readerValue2 = new ICUResourceBundleReader.ReaderValue();
                                readerValue2.reader = iCUResourceBundleImpl2.wholeBundle.reader;
                                readerValue2.res = iCUResourceBundleImpl2.getResource();
                                type = readerValue2.getType();
                                sink.put(key.m327clone(), readerValue2, z);
                            }
                        }
                    } else {
                        sink.put(key, value, z);
                    }
                }
            }
        });
    }

    public void getAllItemsWithFallback(String str, UResource.Sink sink) throws MissingResourceException {
        ICUResourceBundle iCUResourceBundleFindResourceWithFallback;
        int iCountPathKeys = countPathKeys(str);
        if (iCountPathKeys == 0) {
            iCUResourceBundleFindResourceWithFallback = this;
        } else {
            int resDepth = getResDepth();
            String[] strArr = new String[resDepth + iCountPathKeys];
            getResPathKeys(str, iCountPathKeys, strArr, resDepth);
            iCUResourceBundleFindResourceWithFallback = findResourceWithFallback(strArr, resDepth, this, null);
            if (iCUResourceBundleFindResourceWithFallback == null) {
                throw new MissingResourceException("Can't find resource for bundle " + getClass().getName() + ", key " + getType(), str, getKey());
            }
        }
        iCUResourceBundleFindResourceWithFallback.getAllItemsWithFallback(new UResource.Key(), new ICUResourceBundleReader.ReaderValue(), sink, this);
    }

    public void getAllItemsWithFallbackNoFail(String str, UResource.Sink sink) {
        try {
            getAllItemsWithFallback(str, sink);
        } catch (MissingResourceException unused) {
        }
    }

    protected String getBaseName() {
        return this.wholeBundle.baseName;
    }

    public String getKey() {
        return this.key;
    }

    public Locale getLocale() {
        return getULocale().toLocale();
    }

    protected String getLocaleID() {
        return this.wholeBundle.localeID;
    }

    /* JADX INFO: renamed from: getParent, reason: merged with bridge method [inline-methods] */
    public ICUResourceBundle m316getParent() {
        return (ICUResourceBundle) this.parent;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.UResourceTypeMismatchException */
    public String getStringWithFallback(String str) throws UResourceTypeMismatchException, MissingResourceException {
        String strFindStringWithFallback = findStringWithFallback(str, this, null);
        if (strFindStringWithFallback != null) {
            if (strFindStringWithFallback.equals(NO_INHERITANCE_MARKER)) {
                throw new MissingResourceException("Encountered NO_INHERITANCE_MARKER", str, getKey());
            }
            return strFindStringWithFallback;
        }
        throw new MissingResourceException("Can't find resource for bundle " + getClass().getName() + ", key " + getType(), str, getKey());
    }

    @Deprecated
    public final Set<String> getTopLevelKeySet() {
        return this.wholeBundle.topLevelKeys;
    }

    public ULocale getULocale() {
        return this.wholeBundle.ulocale;
    }

    public UResource.Value getValueWithFallback(String str) throws MissingResourceException {
        ICUResourceBundle iCUResourceBundleFindResourceWithFallback;
        if (str.isEmpty()) {
            iCUResourceBundleFindResourceWithFallback = this;
        } else {
            iCUResourceBundleFindResourceWithFallback = findResourceWithFallback(str, this, null);
            if (iCUResourceBundleFindResourceWithFallback == null) {
                throw new MissingResourceException("Can't find resource for bundle " + getClass().getName() + ", key " + getType(), str, getKey());
            }
        }
        ICUResourceBundleReader.ReaderValue readerValue = new ICUResourceBundleReader.ReaderValue();
        ICUResourceBundleImpl iCUResourceBundleImpl = (ICUResourceBundleImpl) iCUResourceBundleFindResourceWithFallback;
        readerValue.reader = iCUResourceBundleImpl.wholeBundle.reader;
        readerValue.res = iCUResourceBundleImpl.getResource();
        return readerValue;
    }

    public ICUResourceBundle getWithFallback(String str) throws MissingResourceException {
        ICUResourceBundle iCUResourceBundleFindResourceWithFallback = findResourceWithFallback(str, this, null);
        if (iCUResourceBundleFindResourceWithFallback != null) {
            if (iCUResourceBundleFindResourceWithFallback.getType() == 0 && iCUResourceBundleFindResourceWithFallback.getString().equals(NO_INHERITANCE_MARKER)) {
                throw new MissingResourceException("Encountered NO_INHERITANCE_MARKER", str, getKey());
            }
            return iCUResourceBundleFindResourceWithFallback;
        }
        throw new MissingResourceException("Can't find resource for bundle " + getClass().getName() + ", key " + getType(), str, getKey());
    }

    protected Enumeration<String> handleGetKeys() {
        return Collections.enumeration(handleKeySet());
    }

    public int hashCode() {
        return 42;
    }

    public boolean isRoot() {
        return this.wholeBundle.localeID.isEmpty() || this.wholeBundle.localeID.equals("root");
    }

    protected boolean isTopLevelResource() {
        return this.container == null;
    }

    protected void setParent(ResourceBundle resourceBundle) {
        this.parent = resourceBundle;
    }

    @Deprecated
    public final void setTopLevelKeySet(Set<String> set) {
        this.wholeBundle.topLevelKeys = set;
    }
}
