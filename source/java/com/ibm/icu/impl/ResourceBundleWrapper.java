package com.ibm.icu.impl;

import com.ibm.icu.impl.locale.BaseLocale;
import com.ibm.icu.util.ULocale;
import com.ibm.icu.util.UResourceBundle;
import java.io.BufferedInputStream;
import java.io.InputStream;
import java.security.AccessController;
import java.security.PrivilegedAction;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.List;
import java.util.MissingResourceException;
import java.util.PropertyResourceBundle;
import java.util.ResourceBundle;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class ResourceBundleWrapper extends UResourceBundle {
    private static CacheBase<String, ResourceBundleWrapper, Loader> BUNDLE_CACHE = new SoftCache<String, ResourceBundleWrapper, Loader>() { // from class: com.ibm.icu.impl.ResourceBundleWrapper.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.ibm.icu.impl.CacheBase
        public ResourceBundleWrapper createInstance(String str, Loader loader) {
            return loader.load();
        }
    };
    private static final boolean DEBUG = ICUDebug.enabled("resourceBundleWrapper");
    private String baseName;
    private ResourceBundle bundle;
    private List<String> keys;
    private String localeID;

    private static abstract class Loader {
        private Loader() {
        }

        abstract ResourceBundleWrapper load();
    }

    private ResourceBundleWrapper(ResourceBundle resourceBundle) {
        this.localeID = null;
        this.baseName = null;
        this.keys = null;
        this.bundle = resourceBundle;
    }

    public static ResourceBundleWrapper getBundleInstance(String str, String str2, ClassLoader classLoader, boolean z) {
        if (classLoader == null) {
            classLoader = ClassLoaderUtil.getClassLoader();
        }
        ResourceBundleWrapper resourceBundleWrapperInstantiateBundle = z ? instantiateBundle(str, str2, null, classLoader, z) : instantiateBundle(str, str2, ULocale.getDefault().getBaseName(), classLoader, z);
        if (resourceBundleWrapperInstantiateBundle != null) {
            return resourceBundleWrapperInstantiateBundle;
        }
        throw new MissingResourceException("Could not find the bundle " + str + (str.indexOf(47) >= 0 ? "/" : BaseLocale.SEP) + str2, "", "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initKeysVector() {
        this.keys = new ArrayList();
        for (ResourceBundleWrapper resourceBundleWrapper = this; resourceBundleWrapper != null; resourceBundleWrapper = (ResourceBundleWrapper) resourceBundleWrapper.getParent()) {
            Enumeration<String> keys = resourceBundleWrapper.bundle.getKeys();
            while (keys.hasMoreElements()) {
                String strNextElement = keys.nextElement();
                if (!this.keys.contains(strNextElement)) {
                    this.keys.add(strNextElement);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ResourceBundleWrapper instantiateBundle(final String str, final String str2, final String str3, final ClassLoader classLoader, final boolean z) {
        final String str4;
        String str5;
        if (str2.isEmpty()) {
            str4 = str;
        } else {
            str4 = str + '_' + str2;
        }
        if (z) {
            str5 = str4;
        } else {
            str5 = str4 + '#' + str3;
        }
        return BUNDLE_CACHE.getInstance(str5, new Loader() { // from class: com.ibm.icu.impl.ResourceBundleWrapper.2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super();
            }

            /* JADX WARN: Code duplicated, block: B:30:0x00ad A[Catch: Exception -> 0x0115, TRY_LEAVE, TryCatch #10 {Exception -> 0x0115, blocks: (B:28:0x0085, B:30:0x00ad, B:42:0x00d9, B:45:0x00df, B:47:0x00e3, B:49:0x00eb, B:51:0x00f3, B:53:0x00fd, B:56:0x010d), top: B:85:0x0085 }] */
            /* JADX WARN: Code duplicated, block: B:59:0x0112  */
            /* JADX WARN: Code duplicated, block: B:69:0x012e  */
            /* JADX WARN: Code duplicated, block: B:70:0x0132  */
            /* JADX WARN: Code duplicated, block: B:72:0x0138  */
            /* JADX WARN: Code duplicated, block: B:85:0x0085 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:86:0x00be A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:92:0x0058 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Instruction removed from duplicated block: B:72:0x0138, please report this as an issue */
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r1v10 */
            /* JADX WARN: Type inference failed for: r1v20 */
            /* JADX WARN: Type inference failed for: r1v21 */
            /* JADX WARN: Type inference failed for: r1v7, types: [java.util.ResourceBundle] */
            /* JADX WARN: Type inference failed for: r1v9 */
            /* JADX WARN: Type inference failed for: r8v1 */
            /* JADX WARN: Type inference failed for: r8v11 */
            /* JADX WARN: Type inference failed for: r8v12 */
            /* JADX WARN: Type inference failed for: r8v13, types: [com.ibm.icu.impl.ResourceBundleWrapper] */
            /* JADX WARN: Type inference failed for: r8v14 */
            /* JADX WARN: Type inference failed for: r8v17, types: [com.ibm.icu.impl.ResourceBundleWrapper] */
            /* JADX WARN: Type inference failed for: r8v19 */
            /* JADX WARN: Type inference failed for: r8v2 */
            /* JADX WARN: Type inference failed for: r8v20 */
            /* JADX WARN: Type inference failed for: r8v21 */
            /* JADX WARN: Type inference failed for: r8v3 */
            /* JADX WARN: Type inference failed for: r8v4 */
            /* JADX WARN: Type inference failed for: r8v5 */
            /* JADX WARN: Type inference failed for: r8v6 */
            /* JADX WARN: Type inference failed for: r8v7 */
            /* JADX WARN: Type inference failed for: r8v8, types: [com.ibm.icu.impl.ResourceBundleWrapper] */
            /* JADX WARN: Type inference failed for: r8v9 */
            @Override // com.ibm.icu.impl.ResourceBundleWrapper.Loader
            public ResourceBundleWrapper load() throws Throwable {
                ResourceBundleWrapper resourceBundleWrapperInstantiateBundle;
                boolean z2;
                ?? InstantiateBundle;
                ?? InstantiateBundle2;
                InputStream inputStream;
                BufferedInputStream bufferedInputStream;
                ResourceBundleWrapper resourceBundleWrapper;
                int iLastIndexOf = str2.lastIndexOf(95);
                boolean z3 = true;
                try {
                    if (iLastIndexOf == -1) {
                        if (str2.isEmpty()) {
                            resourceBundleWrapperInstantiateBundle = null;
                        } else {
                            z2 = true;
                            InstantiateBundle = ResourceBundleWrapper.instantiateBundle(str, "", str3, classLoader, z);
                        }
                        InstantiateBundle2 = new ResourceBundleWrapper((ResourceBundle) classLoader.loadClass(str4).asSubclass(ResourceBundle.class).newInstance());
                        if (InstantiateBundle != 0) {
                            try {
                                InstantiateBundle2.setParent(InstantiateBundle);
                            } catch (ClassNotFoundException | NoClassDefFoundError unused) {
                            } catch (Exception e) {
                                e = e;
                                if (ResourceBundleWrapper.DEBUG) {
                                    System.out.println("failure");
                                }
                                InstantiateBundle2 = InstantiateBundle2;
                                if (ResourceBundleWrapper.DEBUG) {
                                    System.out.println(e);
                                    InstantiateBundle2 = InstantiateBundle2;
                                }
                            }
                        }
                        ((ResourceBundleWrapper) InstantiateBundle2).baseName = str;
                        ((ResourceBundleWrapper) InstantiateBundle2).localeID = str2;
                        InstantiateBundle2 = InstantiateBundle2;
                        z3 = false;
                        if (z3) {
                            try {
                                final String str6 = str4.replace('.', '/') + ".properties";
                                inputStream = (InputStream) AccessController.doPrivileged(new PrivilegedAction<InputStream>() { // from class: com.ibm.icu.impl.ResourceBundleWrapper.2.1
                                    /* JADX WARN: Can't rename method to resolve collision */
                                    @Override // java.security.PrivilegedAction
                                    public InputStream run() {
                                        return classLoader.getResourceAsStream(str6);
                                    }
                                });
                                if (inputStream != null) {
                                    bufferedInputStream = new BufferedInputStream(inputStream);
                                    try {
                                        resourceBundleWrapper = new ResourceBundleWrapper(new PropertyResourceBundle(bufferedInputStream));
                                        if (InstantiateBundle != 0) {
                                            try {
                                                resourceBundleWrapper.setParent(InstantiateBundle);
                                            } catch (Exception unused2) {
                                                InstantiateBundle2 = resourceBundleWrapper;
                                                try {
                                                    bufferedInputStream.close();
                                                } catch (Exception unused3) {
                                                }
                                            } catch (Throwable th) {
                                                th = th;
                                                try {
                                                    bufferedInputStream.close();
                                                } catch (Exception unused4) {
                                                }
                                                throw th;
                                            }
                                        }
                                        resourceBundleWrapper.baseName = str;
                                        resourceBundleWrapper.localeID = str2;
                                        try {
                                            bufferedInputStream.close();
                                        } catch (Exception unused5) {
                                        }
                                        InstantiateBundle2 = resourceBundleWrapper;
                                    } catch (Exception unused6) {
                                    } catch (Throwable th2) {
                                        th = th2;
                                    }
                                }
                                if (InstantiateBundle2 == 0 && !z && !str2.isEmpty() && str2.indexOf(95) < 0 && !ResourceBundleWrapper.localeIDStartsWithLangSubtag(str3, str2)) {
                                    String str7 = str;
                                    String str8 = str3;
                                    InstantiateBundle2 = ResourceBundleWrapper.instantiateBundle(str7, str8, str8, classLoader, z);
                                }
                                if (InstantiateBundle2 == 0 || (z2 && z)) {
                                    InstantiateBundle = InstantiateBundle2;
                                }
                                InstantiateBundle2 = InstantiateBundle;
                            } catch (Exception e2) {
                                if (ResourceBundleWrapper.DEBUG) {
                                    System.out.println("failure");
                                }
                                if (ResourceBundleWrapper.DEBUG) {
                                    System.out.println(e2);
                                }
                            }
                        }
                        if (InstantiateBundle2 != 0) {
                            InstantiateBundle2.initKeysVector();
                        } else if (ResourceBundleWrapper.DEBUG) {
                            System.out.println("Returning null for " + str + BaseLocale.SEP + str2);
                        }
                        return InstantiateBundle2;
                    }
                    resourceBundleWrapperInstantiateBundle = ResourceBundleWrapper.instantiateBundle(str, str2.substring(0, iLastIndexOf), str3, classLoader, z);
                    InstantiateBundle2 = new ResourceBundleWrapper((ResourceBundle) classLoader.loadClass(str4).asSubclass(ResourceBundle.class).newInstance());
                    if (InstantiateBundle != 0) {
                        InstantiateBundle2.setParent(InstantiateBundle);
                    }
                    ((ResourceBundleWrapper) InstantiateBundle2).baseName = str;
                    ((ResourceBundleWrapper) InstantiateBundle2).localeID = str2;
                    InstantiateBundle2 = InstantiateBundle2;
                } catch (ClassNotFoundException | NoClassDefFoundError unused7) {
                    InstantiateBundle2 = 0;
                } catch (Exception e3) {
                    e = e3;
                    InstantiateBundle2 = 0;
                }
                z2 = false;
                InstantiateBundle = resourceBundleWrapperInstantiateBundle;
                z3 = false;
                if (z3) {
                    final String str9 = str4.replace('.', '/') + ".properties";
                    inputStream = (InputStream) AccessController.doPrivileged(new PrivilegedAction<InputStream>() { // from class: com.ibm.icu.impl.ResourceBundleWrapper.2.1
                        /* JADX WARN: Can't rename method to resolve collision */
                        @Override // java.security.PrivilegedAction
                        public InputStream run() {
                            return classLoader.getResourceAsStream(str9);
                        }
                    });
                    if (inputStream != null) {
                        bufferedInputStream = new BufferedInputStream(inputStream);
                        resourceBundleWrapper = new ResourceBundleWrapper(new PropertyResourceBundle(bufferedInputStream));
                        if (InstantiateBundle != 0) {
                            resourceBundleWrapper.setParent(InstantiateBundle);
                        }
                        resourceBundleWrapper.baseName = str;
                        resourceBundleWrapper.localeID = str2;
                        bufferedInputStream.close();
                        InstantiateBundle2 = resourceBundleWrapper;
                    }
                    if (InstantiateBundle2 == 0) {
                        String str10 = str;
                        String str11 = str3;
                        InstantiateBundle2 = ResourceBundleWrapper.instantiateBundle(str10, str11, str11, classLoader, z);
                    }
                    if (InstantiateBundle2 == 0) {
                        InstantiateBundle = InstantiateBundle2;
                    } else {
                        InstantiateBundle = InstantiateBundle2;
                    }
                    InstantiateBundle2 = InstantiateBundle;
                }
                if (InstantiateBundle2 != 0) {
                    InstantiateBundle2.initKeysVector();
                } else if (ResourceBundleWrapper.DEBUG) {
                    System.out.println("Returning null for " + str + BaseLocale.SEP + str2);
                }
                return InstantiateBundle2;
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

    protected String getBaseName() {
        return this.bundle.getClass().getName().replace('.', '/');
    }

    public Enumeration<String> getKeys() {
        return Collections.enumeration(this.keys);
    }

    protected String getLocaleID() {
        return this.localeID;
    }

    public UResourceBundle getParent() {
        return this.parent;
    }

    public ULocale getULocale() {
        return new ULocale(this.localeID);
    }

    protected Object handleGetObject(String str) {
        Object object;
        ResourceBundleWrapper resourceBundleWrapper = this;
        while (true) {
            if (resourceBundleWrapper == null) {
                object = null;
                break;
            }
            try {
                object = resourceBundleWrapper.bundle.getObject(str);
                break;
            } catch (MissingResourceException unused) {
                resourceBundleWrapper = (ResourceBundleWrapper) resourceBundleWrapper.getParent();
            }
        }
        if (object != null) {
            return object;
        }
        throw new MissingResourceException("Can't find resource for bundle " + this.baseName + ", key " + str, getClass().getName(), str);
    }
}
