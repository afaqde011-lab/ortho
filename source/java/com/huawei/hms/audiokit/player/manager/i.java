package com.huawei.hms.audiokit.player.manager;

import com.huawei.hms.api.errorcode.HwAudioErrorCode;
import com.ibm.icu.lang.UCharacter;
import java.util.HashMap;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
class i extends HashMap<Integer, Integer> {
    i() {
        put(201, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_REPEATLY_INTERRUPT));
        put(202, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_LATER_OR_NONETWORK));
        put(203, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_CLICK_BACK));
        put(204, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_CLICK_CANCEL));
        put(205, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_SPACE_NOT_ENOUGH));
        put(206, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_NETWORK_ERROR));
        put(207, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_UNKNOWN));
        put(208, Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_HMS_DONE));
        put(Integer.valueOf(UCharacter.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_D_ID), Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_CLICK_NETWORK_SETTING));
        put(Integer.valueOf(UCharacter.UnicodeBlock.ARABIC_EXTENDED_A_ID), Integer.valueOf(HwAudioErrorCode.ERROR_MODULE_UPGRADE_DISPLAY_OK));
    }
}
