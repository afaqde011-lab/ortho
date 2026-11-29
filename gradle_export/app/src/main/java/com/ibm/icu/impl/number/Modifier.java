package com.ibm.icu.impl.number;

import com.ibm.icu.impl.FormattedStringBuilder;
import com.ibm.icu.impl.StandardPlural;
import java.text.Format;

/* JADX INFO: loaded from: classes4.dex */
public interface Modifier {

    public static class Parameters {
        public ModifierStore obj;
        public StandardPlural plural;
        public Signum signum;
    }

    public enum Signum {
        NEG,
        NEG_ZERO,
        POS_ZERO,
        POS;

        static final int COUNT = values().length;
        public static final Signum[] VALUES = values();
    }

    int apply(FormattedStringBuilder formattedStringBuilder, int i, int i2);

    boolean containsField(Format.Field field);

    int getCodePointCount();

    Parameters getParameters();

    int getPrefixLength();

    boolean isStrong();

    boolean semanticallyEquivalent(Modifier modifier);

    boolean strictEquals(Modifier modifier);

    /* JADX INFO: renamed from: com.ibm.icu.impl.number.Modifier$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static boolean $default$semanticallyEquivalent(Modifier _this, Modifier modifier) {
            Parameters parameters = _this.getParameters();
            Parameters parameters2 = modifier.getParameters();
            if (parameters == null && parameters2 == null) {
                return _this.strictEquals(modifier);
            }
            if (parameters != null && parameters2 != null) {
                if (parameters.obj == null && parameters2.obj == null) {
                    return _this.strictEquals(modifier);
                }
                if (parameters.obj != null && parameters2.obj != null) {
                    for (Signum signum : Signum.VALUES) {
                        for (StandardPlural standardPlural : StandardPlural.VALUES) {
                            Modifier modifier2 = parameters.obj.getModifier(signum, standardPlural);
                            Modifier modifier3 = parameters2.obj.getModifier(signum, standardPlural);
                            if (modifier2 != modifier3 && (modifier2 == null || modifier3 == null || !modifier2.strictEquals(modifier3))) {
                                return false;
                            }
                        }
                    }
                    return true;
                }
            }
            return false;
        }
    }
}
