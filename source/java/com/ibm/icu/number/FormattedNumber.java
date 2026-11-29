package com.ibm.icu.number;

import com.ibm.icu.impl.FormattedStringBuilder;
import com.ibm.icu.impl.FormattedValueStringBuilderImpl;
import com.ibm.icu.impl.Utility;
import com.ibm.icu.impl.number.DecimalQuantity;
import com.ibm.icu.text.ConstrainedFieldPosition;
import com.ibm.icu.text.DisplayOptions;
import com.ibm.icu.text.FormattedValue;
import com.ibm.icu.text.PluralRules;
import com.ibm.icu.util.MeasureUnit;
import java.math.BigDecimal;
import java.text.AttributedCharacterIterator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class FormattedNumber implements FormattedValue {
    final DecimalQuantity fq;
    final String gender;
    final MeasureUnit outputUnit;
    final FormattedStringBuilder string;

    FormattedNumber(FormattedStringBuilder formattedStringBuilder, DecimalQuantity decimalQuantity, MeasureUnit measureUnit, String str) {
        this.string = formattedStringBuilder;
        this.fq = decimalQuantity;
        this.outputUnit = measureUnit;
        this.gender = str;
    }

    public <A extends Appendable> A appendTo(A a) {
        return (A) Utility.appendTo(this.string, a);
    }

    public char charAt(int i) {
        return this.string.charAt(i);
    }

    @Deprecated
    public PluralRules.IFixedDecimal getFixedDecimal() {
        return this.fq;
    }

    @Deprecated
    public String getGender() {
        String str = this.gender;
        return str == null ? "" : str;
    }

    public DisplayOptions.NounClass getNounClass() {
        return DisplayOptions.NounClass.fromIdentifier(this.gender);
    }

    public MeasureUnit getOutputUnit() {
        return this.outputUnit;
    }

    public int length() {
        return this.string.length();
    }

    public boolean nextPosition(ConstrainedFieldPosition constrainedFieldPosition) {
        return FormattedValueStringBuilderImpl.nextPosition(this.string, constrainedFieldPosition, null);
    }

    public CharSequence subSequence(int i, int i2) {
        return this.string.subString(i, i2);
    }

    public BigDecimal toBigDecimal() {
        return this.fq.toBigDecimal();
    }

    public AttributedCharacterIterator toCharacterIterator() {
        return FormattedValueStringBuilderImpl.toCharacterIterator(this.string, null);
    }

    public String toString() {
        return this.string.toString();
    }
}
