package com.ibm.icu.util;

import java.util.Date;

/* JADX INFO: compiled from: RangeDateRule.java */
/* JADX INFO: loaded from: classes5.dex */
class Range {
    public DateRule rule;
    public Date start;

    public Range(Date date, DateRule dateRule) {
        this.start = date;
        this.rule = dateRule;
    }
}
