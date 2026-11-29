package com.ibm.icu.text;

/* JADX INFO: loaded from: classes5.dex */
interface RBNFPostProcessor {
    void init(RuleBasedNumberFormat ruleBasedNumberFormat, String str);

    void process(StringBuilder sb, NFRuleSet nFRuleSet);
}
