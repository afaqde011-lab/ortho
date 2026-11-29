package com.ibm.icu.impl.units;

import com.ibm.icu.util.MeasureUnit;
import org.apache.commons.codec.language.Soundex;

/* JADX INFO: loaded from: classes4.dex */
public class SingleUnitImpl {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private int index = -1;
    private String simpleUnitID = "";
    private int dimensionality = 1;
    private MeasureUnit.MeasurePrefix unitPrefix = MeasureUnit.MeasurePrefix.ONE;

    public SingleUnitImpl copy() {
        SingleUnitImpl singleUnitImpl = new SingleUnitImpl();
        singleUnitImpl.index = this.index;
        singleUnitImpl.dimensionality = this.dimensionality;
        singleUnitImpl.simpleUnitID = this.simpleUnitID;
        singleUnitImpl.unitPrefix = this.unitPrefix;
        return singleUnitImpl;
    }

    public MeasureUnit build() {
        return new MeasureUnitImpl(this).build();
    }

    public String getNeutralIdentifier() {
        StringBuilder sb = new StringBuilder();
        int iAbs = Math.abs(getDimensionality());
        if (iAbs != 1) {
            if (iAbs == 2) {
                sb.append("square-");
            } else if (iAbs == 3) {
                sb.append("cubic-");
            } else if (iAbs <= 15) {
                sb.append("pow");
                sb.append(iAbs);
                sb.append(Soundex.SILENT_MARKER);
            } else {
                throw new IllegalArgumentException("Unit Identifier Syntax Error");
            }
        }
        sb.append(getPrefix().getIdentifier());
        sb.append(getSimpleUnitID());
        return sb.toString();
    }

    int compareTo(SingleUnitImpl singleUnitImpl) {
        int categoryIndexOfSimpleUnit;
        int categoryIndexOfSimpleUnit2;
        int power;
        int power2;
        int i = this.dimensionality;
        if (i < 0 && singleUnitImpl.dimensionality > 0) {
            return 1;
        }
        if ((i > 0 && singleUnitImpl.dimensionality < 0) || (categoryIndexOfSimpleUnit = UnitsData.getCategoryIndexOfSimpleUnit(this.index)) < (categoryIndexOfSimpleUnit2 = UnitsData.getCategoryIndexOfSimpleUnit(singleUnitImpl.index))) {
            return -1;
        }
        if (categoryIndexOfSimpleUnit > categoryIndexOfSimpleUnit2) {
            return 1;
        }
        int i2 = this.index;
        int i3 = singleUnitImpl.index;
        if (i2 < i3) {
            return -1;
        }
        if (i2 > i3) {
            return 1;
        }
        int base = this.unitPrefix.getBase();
        int base2 = singleUnitImpl.unitPrefix.getBase();
        if (base == 1024) {
            power = this.unitPrefix.getPower() * 3;
        } else {
            power = this.unitPrefix.getPower();
        }
        if (base2 == 1024) {
            power2 = singleUnitImpl.unitPrefix.getPower() * 3;
        } else {
            power2 = singleUnitImpl.unitPrefix.getPower();
        }
        if (power < power2) {
            return 1;
        }
        if (power > power2) {
            return -1;
        }
        if (base < base2) {
            return 1;
        }
        return base > base2 ? -1 : 0;
    }

    boolean isCompatibleWith(SingleUnitImpl singleUnitImpl) {
        return compareTo(singleUnitImpl) == 0;
    }

    public String getSimpleUnitID() {
        return this.simpleUnitID;
    }

    public void setSimpleUnit(int i, String[] strArr) {
        this.index = i;
        this.simpleUnitID = strArr[i];
    }

    public int getDimensionality() {
        return this.dimensionality;
    }

    public void setDimensionality(int i) {
        this.dimensionality = i;
    }

    public MeasureUnit.MeasurePrefix getPrefix() {
        return this.unitPrefix;
    }

    public void setPrefix(MeasureUnit.MeasurePrefix measurePrefix) {
        this.unitPrefix = measurePrefix;
    }

    public int getIndex() {
        return this.index;
    }
}
