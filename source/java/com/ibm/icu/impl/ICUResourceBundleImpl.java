package com.ibm.icu.impl;

import com.ibm.icu.util.UResourceBundle;
import com.ibm.icu.util.UResourceTypeMismatchException;
import java.nio.ByteBuffer;
import java.util.HashMap;
import java.util.Set;
import java.util.TreeSet;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
class ICUResourceBundleImpl extends ICUResourceBundle {
    protected int resource;

    static class ResourceArray extends ResourceContainer {
        ResourceArray(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
            this.value = this.wholeBundle.reader.getArray(i);
        }

        public String[] getStringArray() {
            return handleGetStringArray();
        }

        public int getType() {
            return 8;
        }

        protected UResourceBundle handleGet(int i, HashMap<String, String> map, UResourceBundle uResourceBundle) {
            return createBundleObject(i, Integer.toString(i), map, uResourceBundle);
        }

        protected UResourceBundle handleGet(String str, HashMap<String, String> map, UResourceBundle uResourceBundle) {
            return createBundleObject(Integer.parseInt(str), str, map, uResourceBundle);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.UResourceTypeMismatchException */
        protected String[] handleGetStringArray() throws UResourceTypeMismatchException {
            ICUResourceBundleReader iCUResourceBundleReader = this.wholeBundle.reader;
            int size = this.value.getSize();
            String[] strArr = new String[size];
            for (int i = 0; i < size; i++) {
                String string = iCUResourceBundleReader.getString(this.value.getContainerResource(iCUResourceBundleReader, i));
                if (string == null) {
                    throw new UResourceTypeMismatchException("");
                }
                strArr[i] = string;
            }
            return strArr;
        }
    }

    private static final class ResourceBinary extends ICUResourceBundleImpl {
        ResourceBinary(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
        }

        public ByteBuffer getBinary() {
            return this.wholeBundle.reader.getBinary(this.resource);
        }

        public byte[] getBinary(byte[] bArr) {
            return this.wholeBundle.reader.getBinary(this.resource, bArr);
        }

        public int getType() {
            return 1;
        }
    }

    static abstract class ResourceContainer extends ICUResourceBundleImpl {
        protected ICUResourceBundleReader.Container value;

        ResourceContainer(ICUResourceBundle.WholeBundle wholeBundle) {
            super(wholeBundle);
        }

        ResourceContainer(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
        }

        protected UResourceBundle createBundleObject(int i, String str, HashMap<String, String> map, UResourceBundle uResourceBundle) {
            int containerResource = getContainerResource(i);
            if (containerResource != -1) {
                return createBundleObject(str, containerResource, map, uResourceBundle);
            }
            throw new IndexOutOfBoundsException();
        }

        protected int getContainerResource(int i) {
            return this.value.getContainerResource(this.wholeBundle.reader, i);
        }

        public int getSize() {
            return this.value.getSize();
        }

        public String getString(int i) {
            int containerResource = this.value.getContainerResource(this.wholeBundle.reader, i);
            if (containerResource == -1) {
                throw new IndexOutOfBoundsException();
            }
            String string = this.wholeBundle.reader.getString(containerResource);
            return string != null ? string : super.getString(i);
        }
    }

    private static final class ResourceInt extends ICUResourceBundleImpl {
        ResourceInt(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
        }

        public int getInt() {
            return ICUResourceBundleReader.RES_GET_INT(this.resource);
        }

        public int getType() {
            return 7;
        }

        public int getUInt() {
            return ICUResourceBundleReader.RES_GET_UINT(this.resource);
        }
    }

    private static final class ResourceIntVector extends ICUResourceBundleImpl {
        ResourceIntVector(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
        }

        public int[] getIntVector() {
            return this.wholeBundle.reader.getIntVector(this.resource);
        }

        public int getType() {
            return 14;
        }
    }

    private static final class ResourceString extends ICUResourceBundleImpl {
        private String value;

        ResourceString(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
            String string = this.wholeBundle.reader.getString(i);
            if (string.length() < 12 || CacheValue.futureInstancesWillBeStrong()) {
                this.value = string;
            }
        }

        public String getString() {
            String str = this.value;
            return str != null ? str : this.wholeBundle.reader.getString(this.resource);
        }

        public int getType() {
            return 0;
        }
    }

    static class ResourceTable extends ResourceContainer {
        ResourceTable(ICUResourceBundle.WholeBundle wholeBundle, int i) {
            super(wholeBundle);
            this.value = wholeBundle.reader.getTable(i);
        }

        ResourceTable(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
            super(iCUResourceBundleImpl, str, i);
            this.value = this.wholeBundle.reader.getTable(i);
        }

        String findString(String str) {
            ICUResourceBundleReader iCUResourceBundleReader = this.wholeBundle.reader;
            int iFindTableItem = ((ICUResourceBundleReader.Table) this.value).findTableItem(iCUResourceBundleReader, str);
            if (iFindTableItem < 0) {
                return null;
            }
            return iCUResourceBundleReader.getString(this.value.getContainerResource(iCUResourceBundleReader, iFindTableItem));
        }

        protected String getKey(int i) {
            return ((ICUResourceBundleReader.Table) this.value).getKey(this.wholeBundle.reader, i);
        }

        public int getType() {
            return 2;
        }

        protected UResourceBundle handleGet(int i, HashMap<String, String> map, UResourceBundle uResourceBundle) {
            String key = ((ICUResourceBundleReader.Table) this.value).getKey(this.wholeBundle.reader, i);
            if (key != null) {
                return createBundleObject(key, getContainerResource(i), map, uResourceBundle);
            }
            throw new IndexOutOfBoundsException();
        }

        protected UResourceBundle handleGet(String str, HashMap<String, String> map, UResourceBundle uResourceBundle) {
            int iFindTableItem = ((ICUResourceBundleReader.Table) this.value).findTableItem(this.wholeBundle.reader, str);
            if (iFindTableItem < 0) {
                return null;
            }
            return createBundleObject(str, getContainerResource(iFindTableItem), map, uResourceBundle);
        }

        protected Object handleGetObject(String str) {
            ICUResourceBundleReader iCUResourceBundleReader = this.wholeBundle.reader;
            int iFindTableItem = ((ICUResourceBundleReader.Table) this.value).findTableItem(iCUResourceBundleReader, str);
            if (iFindTableItem >= 0) {
                int containerResource = this.value.getContainerResource(iCUResourceBundleReader, iFindTableItem);
                String string = iCUResourceBundleReader.getString(containerResource);
                if (string != null) {
                    return string;
                }
                ICUResourceBundleReader.Array array = iCUResourceBundleReader.getArray(containerResource);
                if (array != null) {
                    int size = array.getSize();
                    String[] strArr = new String[size];
                    for (int i = 0; i != size; i++) {
                        String string2 = iCUResourceBundleReader.getString(array.getContainerResource(iCUResourceBundleReader, i));
                        if (string2 != null) {
                            strArr[i] = string2;
                        }
                    }
                    return strArr;
                }
            }
            return super.handleGetObject(str);
        }

        protected Set<String> handleKeySet() {
            ICUResourceBundleReader iCUResourceBundleReader = this.wholeBundle.reader;
            TreeSet treeSet = new TreeSet();
            ICUResourceBundleReader.Table table = (ICUResourceBundleReader.Table) this.value;
            for (int i = 0; i < table.getSize(); i++) {
                treeSet.add(table.getKey(iCUResourceBundleReader, i));
            }
            return treeSet;
        }
    }

    ICUResourceBundleImpl(ICUResourceBundle.WholeBundle wholeBundle) {
        super(wholeBundle);
        this.resource = wholeBundle.reader.getRootResource();
    }

    protected ICUResourceBundleImpl(ICUResourceBundleImpl iCUResourceBundleImpl, String str, int i) {
        super(iCUResourceBundleImpl, str);
        this.resource = i;
    }

    protected final ICUResourceBundle createBundleObject(String str, int i, HashMap<String, String> map, UResourceBundle uResourceBundle) {
        int iRES_GET_TYPE = ICUResourceBundleReader.RES_GET_TYPE(i);
        if (iRES_GET_TYPE == 14) {
            return new ResourceIntVector(this, str, i);
        }
        switch (iRES_GET_TYPE) {
            case 0:
            case 6:
                return new ResourceString(this, str, i);
            case 1:
                return new ResourceBinary(this, str, i);
            case 2:
            case 4:
            case 5:
                return new ResourceTable(this, str, i);
            case 3:
                return getAliasedResource(this, null, 0, str, i, map, uResourceBundle);
            case 7:
                return new ResourceInt(this, str, i);
            case 8:
            case 9:
                return new ResourceArray(this, str, i);
            default:
                throw new IllegalStateException("The resource type is unknown");
        }
    }

    public int getResource() {
        return this.resource;
    }
}
