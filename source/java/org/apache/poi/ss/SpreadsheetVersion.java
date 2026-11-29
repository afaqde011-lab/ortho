package org.apache.poi.ss;

import net.lingala.zip4j.util.InternalZipConstants;
import org.apache.poi.hssf.record.formula.eval.FunctionEval;
import org.apache.poi.ss.util.CellReference;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public enum SpreadsheetVersion {
    EXCEL97(InternalZipConstants.MIN_SPLIT_LENGTH, 256, 30, 3, 32767),
    EXCEL2007(1048576, 16384, FunctionEval.FunctionID.EXTERNAL_FUNC, Integer.MAX_VALUE, 32767);

    private final int _maxColumns;
    private final int _maxCondFormats;
    private final int _maxFunctionArgs;
    private final int _maxRows;
    private final int _maxTextLength;

    SpreadsheetVersion(int i, int i2, int i3, int i4, int i5) {
        this._maxRows = i;
        this._maxColumns = i2;
        this._maxFunctionArgs = i3;
        this._maxCondFormats = i4;
        this._maxTextLength = i5;
    }

    public int getLastColumnIndex() {
        return this._maxColumns - 1;
    }

    public String getLastColumnName() {
        return CellReference.convertNumToColString(getLastColumnIndex());
    }

    public int getLastRowIndex() {
        return this._maxRows - 1;
    }

    public int getMaxColumns() {
        return this._maxColumns;
    }

    public int getMaxConditionalFormats() {
        return this._maxCondFormats;
    }

    public int getMaxFunctionArgs() {
        return this._maxFunctionArgs;
    }

    public int getMaxRows() {
        return this._maxRows;
    }

    public int getMaxTextLength() {
        return this._maxTextLength;
    }
}
