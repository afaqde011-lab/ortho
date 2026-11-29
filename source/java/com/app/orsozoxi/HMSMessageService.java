package com.app.orsozoxi;

import android.util.Log;
import com.huawei.hms.push.HmsMessageService;
import com.huawei.hms.push.RemoteMessage;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class HMSMessageService extends HmsMessageService {
    public void onMessageReceived(RemoteMessage remoteMessage) {
        super.onMessageReceived(remoteMessage);
    }

    public void onNewToken(String str) {
        super.onNewToken(str);
        Log.d("Huawei", "newToken" + str);
    }
}
