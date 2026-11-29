package it.gmariotti.changelibs.library.parser;

import android.content.Context;
import it.gmariotti.changelibs.library.internal.ChangeLog;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class BaseParser {
    protected boolean bulletedList;
    protected Context mContext;

    public BaseParser(Context context) {
        this.mContext = context;
    }

    public abstract ChangeLog readChangeLogFile() throws Exception;
}
