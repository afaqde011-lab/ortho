package org.apache.poi.hssf.record.formula.functions;

import java.util.Date;
import java.util.GregorianCalendar;
import org.apache.poi.hssf.record.formula.eval.ErrorEval;
import org.apache.poi.hssf.record.formula.eval.EvaluationException;
import org.apache.poi.hssf.record.formula.eval.NumberEval;
import org.apache.poi.hssf.record.formula.eval.OperandResolver;
import org.apache.poi.hssf.record.formula.eval.ValueEval;
import org.apache.poi.hssf.usermodel.HSSFDateUtil;

/* JADX INFO: loaded from: classes6.dex */
public final class CalendarFieldFunction extends Fixed1ArgFunction {
    private final int _dateFieldId;
    private final boolean _needsOneBaseAdjustment;
    public static final Function YEAR = new CalendarFieldFunction(1, false);
    public static final Function MONTH = new CalendarFieldFunction(2, true);
    public static final Function DAY = new CalendarFieldFunction(5, false);

    private CalendarFieldFunction(int i, boolean z) {
        this._dateFieldId = i;
        this._needsOneBaseAdjustment = z;
    }

    @Override // org.apache.poi.hssf.record.formula.functions.Function1Arg
    public final ValueEval evaluate(int i, int i2, ValueEval valueEval) {
        try {
            int iCoerceValueToInt = OperandResolver.coerceValueToInt(OperandResolver.getSingleValue(valueEval, i, i2));
            if (iCoerceValueToInt < 0) {
                return ErrorEval.NUM_ERROR;
            }
            return new NumberEval(getCalField(iCoerceValueToInt));
        } catch (EvaluationException e) {
            return e.getErrorEval();
        }
    }

    private int getCalField(int i) {
        if (i == 0) {
            int i2 = this._dateFieldId;
            if (i2 == 1) {
                return 1900;
            }
            if (i2 == 2) {
                return 1;
            }
            if (i2 == 5) {
                return 0;
            }
            throw new IllegalStateException("bad date field " + this._dateFieldId);
        }
        Date javaDate = HSSFDateUtil.getJavaDate(i, false);
        GregorianCalendar gregorianCalendar = new GregorianCalendar();
        gregorianCalendar.setTime(javaDate);
        int i3 = gregorianCalendar.get(this._dateFieldId);
        return this._needsOneBaseAdjustment ? i3 + 1 : i3;
    }
}
