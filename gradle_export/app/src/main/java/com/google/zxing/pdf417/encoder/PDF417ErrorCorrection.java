package com.google.zxing.pdf417.encoder;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import com.facebook.internal.FacebookRequestErrorClassification;
import com.google.zxing.WriterException;
import com.google.zxing.pdf417.PDF417Common;
import com.ibm.icu.impl.Normalizer2Impl;
import com.ibm.icu.impl.coll.CollationFastLatin;
import com.ibm.icu.lang.UCharacter;
import it.feio.android.checklistview.interfaces.Constants;
import net.fortuna.ical4j.util.Dates;
import org.apache.http.HttpStatus;
import org.apache.poi.hssf.record.UnknownRecord;

/* JADX INFO: loaded from: classes4.dex */
final class PDF417ErrorCorrection {
    private static final int[][] EC_COEFFICIENTS = {new int[]{27, 917}, new int[]{522, 568, 723, 809}, new int[]{237, 308, 436, UCharacter.UnicodeBlock.GUNJALA_GONDI_ID, 646, 653, 428, 379}, new int[]{UCharacter.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_F_ID, 562, 232, 755, 599, 524, 801, 132, UCharacter.UnicodeBlock.NYIAKENG_PUACHUE_HMONG_ID, 116, UnknownRecord.CODENAME_1BA, 428, UCharacter.UnicodeBlock.NYIAKENG_PUACHUE_HMONG_ID, 42, 176, 65}, new int[]{361, 575, 922, 525, 176, 586, 640, UCharacter.UnicodeBlock.ARABIC_EXTENDED_C_ID, 536, 742, 677, 742, 687, UCharacter.UnicodeBlock.GUNJALA_GONDI_ID, 193, 517, UCharacter.UnicodeBlock.TANGUT_COMPONENTS_ID, 494, 263, 147, 593, 800, 571, UCharacter.UnicodeBlock.ZNAMENNY_MUSICAL_NOTATION_ID, 803, 133, 231, 390, 685, UCharacter.UnicodeBlock.GARAY_ID, 63, HttpStatus.SC_GONE}, new int[]{539, 422, 6, 93, 862, 771, 453, 106, TypedValues.MotionType.TYPE_QUANTIZE_MOTIONSTEPS, UCharacter.UnicodeBlock.MAKASAR_ID, 107, 505, 733, 877, 381, TypedValues.MotionType.TYPE_QUANTIZE_INTERPOLATOR_ID, 723, 476, 462, 172, 430, TypedValues.MotionType.TYPE_POLAR_RELATIVETO, 858, 822, 543, 376, 511, 400, 672, 762, UCharacter.UnicodeBlock.GEORGIAN_EXTENDED_ID, 184, 440, 35, 519, 31, 460, 594, 225, 535, 517, 352, TypedValues.MotionType.TYPE_ANIMATE_RELATIVE_TO, 158, 651, 201, 488, 502, 648, 733, 717, 83, HttpStatus.SC_NOT_FOUND, 97, UCharacter.UnicodeBlock.ZANABAZAR_SQUARE_ID, 771, 840, 629, 4, 381, 843, 623, UCharacter.UnicodeBlock.BHAIKSUKI_ID, 543}, new int[]{521, 310, 864, 547, 858, 580, UCharacter.UnicodeBlock.OTTOMAN_SIYAQ_NUMBERS_ID, 379, 53, 779, 897, 444, 400, 925, 749, HttpStatus.SC_UNSUPPORTED_MEDIA_TYPE, 822, 93, UCharacter.UnicodeBlock.SHARADA_ID, 208, PDF417Common.MAX_CODEWORDS_IN_BARCODE, UCharacter.UnicodeBlock.PALMYRENE_ID, 583, 620, UCharacter.UnicodeBlock.PSALTER_PAHLAVI_ID, 148, 447, 631, UCharacter.UnicodeBlock.EGYPTIAN_HIEROGLYPH_FORMAT_CONTROLS_ID, 908, 490, TypedValues.TransitionType.TYPE_AUTO_TRANSITION, 516, 258, 457, 907, 594, 723, 674, UCharacter.UnicodeBlock.EGYPTIAN_HIEROGLYPH_FORMAT_CONTROLS_ID, UCharacter.UnicodeBlock.TANGUT_ID, 96, 684, 432, 686, TypedValues.MotionType.TYPE_ANIMATE_CIRCLEANGLE_TO, 860, 569, 193, UCharacter.UnicodeBlock.SUNDANESE_SUPPLEMENT_ID, 129, 186, 236, UCharacter.UnicodeBlock.MAKASAR_ID, 192, 775, UCharacter.UnicodeBlock.SOYOMBO_ID, 173, 40, 379, 712, 463, 646, 776, 171, 491, UCharacter.UnicodeBlock.SMALL_KANA_EXTENSION_ID, 763, 156, 732, 95, UCharacter.UnicodeBlock.NEWA_ID, 447, 90, 507, 48, 228, 821, 808, 898, 784, 663, 627, 378, 382, 262, 380, TypedValues.MotionType.TYPE_QUANTIZE_MOTION_PHASE, 754, UCharacter.UnicodeBlock.SYMBOLS_FOR_LEGACY_COMPUTING_SUPPLEMENT_ID, 89, 614, 87, 432, 670, 616, 157, 374, 242, 726, 600, UCharacter.UnicodeBlock.MONGOLIAN_SUPPLEMENT_ID, 375, 898, 845, 454, 354, 130, 814, 587, 804, 34, UCharacter.UnicodeBlock.ARABIC_MATHEMATICAL_ALPHABETIC_SYMBOLS_ID, UCharacter.UnicodeBlock.GARAY_ID, 539, UCharacter.UnicodeBlock.SMALL_KANA_EXTENSION_ID, 827, 865, 37, 517, 834, 315, 550, 86, 801, 4, 108, 539}, new int[]{524, 894, 75, 766, 882, 857, 74, 204, 82, 586, 708, 250, TypedValues.Custom.TYPE_DIMENSION, 786, 138, 720, 858, 194, 311, 913, UCharacter.UnicodeBlock.KANA_EXTENDED_A_ID, 190, 375, 850, 438, 733, 194, UCharacter.UnicodeBlock.ZANABAZAR_SQUARE_ID, 201, UCharacter.UnicodeBlock.ZANABAZAR_SQUARE_ID, 828, 757, 710, 814, 919, 89, 68, 569, 11, 204, 796, TypedValues.MotionType.TYPE_ANIMATE_RELATIVE_TO, 540, 913, 801, TypedValues.TransitionType.TYPE_DURATION, 799, 137, 439, 418, 592, 668, 353, 859, 370, 694, UCharacter.UnicodeBlock.KAKTOVIK_NUMERALS_ID, 240, UCharacter.UnicodeBlock.MIAO_ID, 257, UCharacter.UnicodeBlock.GUNJALA_GONDI_ID, 549, UCharacter.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_D_ID, 884, 315, 70, UCharacter.UnicodeBlock.EGYPTIAN_HIEROGLYPHS_EXTENDED_A_ID, 793, 490, UCharacter.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_F_ID, 877, 162, 749, 812, 684, 461, UCharacter.UnicodeBlock.OL_ONAL_ID, 376, 849, 521, 307, UCharacter.UnicodeBlock.SOGDIAN_ID, 803, 712, 19, 358, 399, 908, 103, 511, 51, 8, 517, 225, UCharacter.UnicodeBlock.MEDEFAIDRIN_ID, 470, 637, 731, 66, 255, 917, UCharacter.UnicodeBlock.MONGOLIAN_SUPPLEMENT_ID, 463, 830, 730, 433, 848, 585, 136, 538, TypedValues.Custom.TYPE_REFERENCE, 90, 2, UCharacter.UnicodeBlock.OLD_SOGDIAN_ID, 743, 199, 655, TypedValues.Custom.TYPE_STRING, UCharacter.UnicodeBlock.EGYPTIAN_HIEROGLYPHS_EXTENDED_A_ID, 49, 802, 580, 355, Normalizer2Impl.Hangul.JAMO_VT_COUNT, 188, 462, 10, 134, 628, UCharacter.UnicodeBlock.ZNAMENNY_MUSICAL_NOTATION_ID, 479, 130, 739, 71, 263, 318, 374, 601, 192, TypedValues.MotionType.TYPE_ANIMATE_RELATIVE_TO, 142, 673, 687, 234, 722, CollationFastLatin.LATIN_LIMIT, 177, 752, TypedValues.MotionType.TYPE_PATHMOTION_ARC, 640, 455, 193, 689, TypedValues.TransitionType.TYPE_TRANSITION_FLAGS, 805, 641, 48, 60, 732, 621, 895, 544, 261, 852, 655, 309, 697, 755, 756, 60, 231, 773, 434, 421, 726, 528, 503, 118, 49, 795, 32, 144, 500, 238, 836, 394, UCharacter.UnicodeBlock.ZANABAZAR_SQUARE_ID, 566, UCharacter.UnicodeBlock.VITHKUQI_ID, 9, 647, 550, 73, 914, 342, 126, 32, 681, UCharacter.UnicodeBlock.GURUNG_KHEMA_ID, 792, 620, 60, TypedValues.MotionType.TYPE_POLAR_RELATIVETO, 441, 180, 791, 893, 754, TypedValues.MotionType.TYPE_ANIMATE_RELATIVE_TO, CollationFastLatin.LATIN_MAX, 228, 749, 760, UCharacter.UnicodeBlock.MEETEI_MAYEK_EXTENSIONS_ID, 54, UCharacter.UnicodeBlock.SMALL_KANA_EXTENSION_ID, 134, 54, 834, UCharacter.UnicodeBlock.TAMIL_SUPPLEMENT_ID, 922, 191, 910, 532, TypedValues.MotionType.TYPE_POLAR_RELATIVETO, 829, 189, 20, 167, 29, 872, 449, 83, 402, 41, 656, 505, 579, 481, 173, HttpStatus.SC_NOT_FOUND, 251, 688, 95, 497, 555, 642, 543, 307, 159, 924, 558, 648, 55, 497, 10}, new int[]{352, 77, 373, 504, 35, 599, 428, 207, HttpStatus.SC_CONFLICT, 574, 118, 498, UCharacter.UnicodeBlock.HANIFI_ROHINGYA_ID, 380, Constants.DELETE_ITEM_DELAY, 492, 197, UCharacter.UnicodeBlock.CYRILLIC_EXTENDED_C_ID, 920, 155, 914, UCharacter.UnicodeBlock.TAMIL_SUPPLEMENT_ID, 229, 643, UCharacter.UnicodeBlock.NANDINAGARI_ID, 871, 306, 88, 87, 193, 352, 781, 846, 75, UCharacter.UnicodeBlock.NAG_MUNDARI_ID, 520, 435, 543, 203, 666, 249, 346, 781, 621, 640, UCharacter.UnicodeBlock.MARCHEN_ID, 794, 534, 539, 781, HttpStatus.SC_REQUEST_TIMEOUT, 390, 644, 102, 476, 499, UCharacter.UnicodeBlock.OLD_SOGDIAN_ID, 632, 545, 37, 858, 916, 552, 41, 542, UCharacter.UnicodeBlock.MEDEFAIDRIN_ID, 122, UCharacter.UnicodeBlock.TANGUT_ID, CollationFastLatin.LATIN_MAX, 800, 485, 98, 752, 472, 761, 107, 784, 860, 658, 741, UCharacter.UnicodeBlock.OLD_SOGDIAN_ID, 204, 681, HttpStatus.SC_PROXY_AUTHENTICATION_REQUIRED, 855, 85, 99, 62, 482, 180, 20, UCharacter.UnicodeBlock.SMALL_KANA_EXTENSION_ID, 451, 593, 913, 142, 808, 684, UCharacter.UnicodeBlock.MAKASAR_ID, 536, 561, 76, 653, 899, 729, 567, 744, 390, 513, 192, 516, 258, 240, 518, 794, 395, 768, 848, 51, TypedValues.MotionType.TYPE_QUANTIZE_MOTIONSTEPS, CollationFastLatin.LATIN_LIMIT, 168, 190, 826, UCharacter.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_I_ID, 596, 786, 303, 570, 381, HttpStatus.SC_UNSUPPORTED_MEDIA_TYPE, 641, 156, 237, 151, 429, 531, 207, 676, 710, 89, 168, 304, 402, 40, 708, 575, 162, 864, 229, 65, 861, 841, 512, 164, 477, UCharacter.UnicodeBlock.BASSA_VAH_ID, 92, 358, 785, UCharacter.UnicodeBlock.MAYAN_NUMERALS_ID, 357, 850, 836, 827, 736, TypedValues.TransitionType.TYPE_TRANSITION_FLAGS, 94, 8, 494, 114, 521, 2, 499, 851, 543, 152, 729, 771, 95, UCharacter.UnicodeBlock.SIDDHAM_ID, 361, 578, UCharacter.UnicodeBlock.CYRILLIC_EXTENDED_D_ID, 856, 797, UCharacter.UnicodeBlock.MEDEFAIDRIN_ID, 51, 684, 466, 533, 820, 669, 45, TypedValues.Custom.TYPE_COLOR, 452, 167, 342, UCharacter.UnicodeBlock.PALMYRENE_ID, 173, 35, 463, 651, 51, 699, 591, 452, 578, 37, 124, UCharacter.UnicodeBlock.SYMBOLS_AND_PICTOGRAPHS_EXTENDED_A_ID, UCharacter.UnicodeBlock.KIRAT_RAI_ID, 552, 43, 427, 119, 662, 777, 475, 850, 764, 364, 578, 911, UCharacter.UnicodeBlock.GEORGIAN_EXTENDED_ID, 711, 472, 420, UCharacter.UnicodeBlock.PAU_CIN_HAU_ID, UCharacter.UnicodeBlock.MAYAN_NUMERALS_ID, 594, 394, 511, UCharacter.UnicodeBlock.NAG_MUNDARI_ID, 589, 777, 699, 688, 43, HttpStatus.SC_REQUEST_TIMEOUT, 842, CollationFastLatin.LATIN_MAX, 721, 521, 560, 644, 714, 559, 62, 145, 873, 663, 713, 159, 672, 729, 624, 59, 193, HttpStatus.SC_EXPECTATION_FAILED, 158, UCharacter.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_D_ID, 563, 564, 343, 693, 109, TypedValues.MotionType.TYPE_DRAW_PATH, 563, 365, 181, 772, 677, 310, UCharacter.UnicodeBlock.SIDDHAM_ID, 353, 708, HttpStatus.SC_GONE, 579, 870, 617, 841, 632, 860, UCharacter.UnicodeBlock.MEDEFAIDRIN_ID, 536, 35, 777, 618, 586, 424, 833, 77, 597, 346, UCharacter.UnicodeBlock.MONGOLIAN_SUPPLEMENT_ID, 757, 632, 695, 751, UCharacter.UnicodeBlock.GURUNG_KHEMA_ID, UCharacter.UnicodeBlock.SHORTHAND_FORMAT_CONTROLS_ID, 184, 45, 787, 680, 18, 66, HttpStatus.SC_PROXY_AUTHENTICATION_REQUIRED, 369, 54, 492, 228, 613, 830, 922, 437, 519, 644, TypedValues.Custom.TYPE_DIMENSION, 789, 420, 305, 441, 207, 300, 892, 827, 141, 537, 381, 662, 513, 56, 252, FacebookRequestErrorClassification.EC_TOO_MANY_USER_ACTION_CALLS, 242, 797, 838, 837, 720, 224, 307, 631, 61, 87, 560, 310, 756, 665, 397, 808, 851, 309, 473, 795, 378, 31, 647, 915, 459, 806, 590, 731, TypedValues.CycleType.TYPE_WAVE_PHASE, UCharacter.UnicodeBlock.MIAO_ID, 548, 249, UCharacter.UnicodeBlock.ARABIC_EXTENDED_C_ID, 881, 699, 535, 673, 782, UCharacter.UnicodeBlock.ARABIC_EXTENDED_A_ID, 815, TypedValues.Custom.TYPE_DIMENSION, 303, 843, 922, UCharacter.UnicodeBlock.CHESS_SYMBOLS_ID, 73, 469, 791, 660, 162, 498, 308, 155, 422, 907, 817, 187, 62, 16, TypedValues.CycleType.TYPE_WAVE_PHASE, 535, UCharacter.UnicodeBlock.SYMBOLS_FOR_LEGACY_COMPUTING_SUPPLEMENT_ID, UCharacter.UnicodeBlock.INDIC_SIYAQ_NUMBERS_ID, 437, 375, UCharacter.UnicodeBlock.TANGUT_COMPONENTS_ID, TypedValues.MotionType.TYPE_QUANTIZE_MOTIONSTEPS, UCharacter.UnicodeBlock.OTTOMAN_SIYAQ_NUMBERS_ID, 183, 923, 116, 667, 751, 353, 62, Dates.MAX_DAYS_PER_YEAR, 691, 379, 687, 842, 37, 357, 720, 742, UCharacter.UnicodeBlock.GARAY_ID, 5, 39, 923, 311, 424, 242, 749, UCharacter.UnicodeBlock.ARABIC_EXTENDED_C_ID, 54, 669, 316, 342, UCharacter.UnicodeBlock.TAMIL_SUPPLEMENT_ID, 534, 105, 667, 488, 640, 672, 576, 540, 316, 486, 721, TypedValues.MotionType.TYPE_QUANTIZE_MOTIONSTEPS, 46, 656, 447, 171, 616, 464, 190, 531, UCharacter.UnicodeBlock.SMALL_KANA_EXTENSION_ID, UCharacter.UnicodeBlock.ARABIC_EXTENDED_C_ID, 762, 752, 533, 175, 134, 14, 381, 433, 717, 45, 111, 20, 596, UCharacter.UnicodeBlock.GUNJALA_GONDI_ID, 736, 138, 646, HttpStatus.SC_LENGTH_REQUIRED, 877, 669, 141, 919, 45, 780, HttpStatus.SC_PROXY_AUTHENTICATION_REQUIRED, 164, UCharacter.UnicodeBlock.KIRAT_RAI_ID, 899, 165, 726, 600, UCharacter.UnicodeBlock.KAKTOVIK_NUMERALS_ID, 498, 655, 357, 752, 768, UCharacter.UnicodeBlock.COPTIC_EPACT_NUMBERS_ID, 849, 647, 63, 310, 863, 251, Dates.MAX_DAYS_PER_YEAR, 304, UCharacter.UnicodeBlock.DOGRA_ID, 738, 675, HttpStatus.SC_GONE, 389, UCharacter.UnicodeBlock.PALMYRENE_ID, 31, 121, 303, 263}};

    private PDF417ErrorCorrection() {
    }

    static int getErrorCorrectionCodewordCount(int i) {
        if (i < 0 || i > 8) {
            throw new IllegalArgumentException("Error correction level must be between 0 and 8!");
        }
        return 1 << (i + 1);
    }

    static int getRecommendedMinimumErrorCorrectionLevel(int i) throws WriterException {
        if (i <= 0) {
            throw new IllegalArgumentException("n must be > 0");
        }
        if (i <= 40) {
            return 2;
        }
        if (i <= 160) {
            return 3;
        }
        if (i <= 320) {
            return 4;
        }
        if (i <= 863) {
            return 5;
        }
        throw new WriterException("No recommendation possible");
    }

    static String generateErrorCorrection(CharSequence charSequence, int i) {
        int errorCorrectionCodewordCount = getErrorCorrectionCodewordCount(i);
        char[] cArr = new char[errorCorrectionCodewordCount];
        int length = charSequence.length();
        for (int i2 = 0; i2 < length; i2++) {
            int i3 = errorCorrectionCodewordCount - 1;
            int iCharAt = (charSequence.charAt(i2) + cArr[i3]) % PDF417Common.NUMBER_OF_CODEWORDS;
            while (i3 > 0) {
                cArr[i3] = (char) ((cArr[i3 - 1] + (929 - ((EC_COEFFICIENTS[i][i3] * iCharAt) % PDF417Common.NUMBER_OF_CODEWORDS))) % PDF417Common.NUMBER_OF_CODEWORDS);
                i3--;
            }
            cArr[0] = (char) ((929 - ((iCharAt * EC_COEFFICIENTS[i][0]) % PDF417Common.NUMBER_OF_CODEWORDS)) % PDF417Common.NUMBER_OF_CODEWORDS);
        }
        StringBuilder sb = new StringBuilder(errorCorrectionCodewordCount);
        for (int i4 = errorCorrectionCodewordCount - 1; i4 >= 0; i4--) {
            char c = cArr[i4];
            if (c != 0) {
                cArr[i4] = (char) (929 - c);
            }
            sb.append(cArr[i4]);
        }
        return sb.toString();
    }
}
