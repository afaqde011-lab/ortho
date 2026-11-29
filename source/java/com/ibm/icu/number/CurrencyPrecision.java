package com.ibm.icu.number;

import com.ibm.icu.util.Currency;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class CurrencyPrecision extends Precision {
    CurrencyPrecision() {
    }

    public Precision withCurrency(Currency currency) {
        if (currency == null) {
            throw new IllegalArgumentException("Currency must not be null");
        }
        Precision precisionConstructFromCurrency = constructFromCurrency(this, currency);
        precisionConstructFromCurrency.trailingZeroDisplay = this.trailingZeroDisplay;
        return precisionConstructFromCurrency;
    }
}
