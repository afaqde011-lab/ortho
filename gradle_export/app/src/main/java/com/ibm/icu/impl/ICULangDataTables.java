package com.ibm.icu.impl;

import com.ibm.icu.util.ULocale;

/* JADX INFO: loaded from: classes4.dex */
public class ICULangDataTables extends LocaleDisplayNamesImpl.ICUDataTables {
    @Override // com.ibm.icu.impl.LocaleDisplayNamesImpl.ICUDataTables, com.ibm.icu.impl.LocaleDisplayNamesImpl.DataTables
    public /* bridge */ /* synthetic */ LocaleDisplayNamesImpl.DataTable get(ULocale uLocale, boolean z) {
        return super.get(uLocale, z);
    }

    public ICULangDataTables() {
        super(ICUData.ICU_LANG_BASE_NAME);
    }
}
