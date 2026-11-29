package com.facebook.places.internal;

import android.location.Location;

/* JADX INFO: loaded from: classes4.dex */
public interface LocationScanner {
    Location getLocation() throws ScannerException;

    void initAndCheckEligibility() throws ScannerException;
}
