package com.huawei.hms.audiokit.player.manager;

import android.os.RemoteException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public interface HwAudioManager {
    void addPlayerStatusListener(HwAudioStatusListener hwAudioStatusListener) throws RemoteException;

    HwAudioConfigManager getConfigManager();

    HwAudioEffectManager getEffectManager();

    HwAudioPlayerManager getPlayerManager();

    HwAudioQueueManager getQueueManager();

    void removePlayerStatusListener(HwAudioStatusListener hwAudioStatusListener) throws RemoteException;
}
