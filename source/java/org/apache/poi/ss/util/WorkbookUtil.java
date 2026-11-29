package org.apache.poi.ss.util;

import org.apache.http.message.TokenParser;
import org.apache.poi.ss.usermodel.ShapeTypes;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class WorkbookUtil {
    /* JADX WARN: Code duplicated, block: B:21:0x003f  */
    public static final String createSafeSheetName(String str) {
        if (str == null) {
            return "null";
        }
        if (str.length() < 1) {
            return "empty";
        }
        int iMin = Math.min(31, str.length());
        StringBuilder sb = new StringBuilder(str.substring(0, iMin));
        for (int i = 0; i < iMin; i++) {
            char cCharAt = sb.charAt(i);
            if (cCharAt != '\'') {
                if (cCharAt != '*' && cCharAt != '/' && cCharAt != '?') {
                    switch (cCharAt) {
                        case ShapeTypes.RIGHT_BRACKET /* 91 */:
                        case ShapeTypes.LEFT_BRACE /* 92 */:
                        case ShapeTypes.RIGHT_BRACE /* 93 */:
                            sb.setCharAt(i, TokenParser.SP);
                            break;
                    }
                } else {
                    sb.setCharAt(i, TokenParser.SP);
                }
            } else if (i == 0 || i == iMin - 1) {
                sb.setCharAt(i, TokenParser.SP);
            }
        }
        return sb.toString();
    }

    public static void validateSheetName(String str) {
        if (str == null) {
            throw new IllegalArgumentException("sheetName must not be null");
        }
        int length = str.length();
        if (length < 1) {
            throw new IllegalArgumentException("sheetName must not be empty string");
        }
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt != '*' && cCharAt != '/' && cCharAt != ':' && cCharAt != '?') {
                switch (cCharAt) {
                    case ShapeTypes.RIGHT_BRACKET /* 91 */:
                    case ShapeTypes.LEFT_BRACE /* 92 */:
                    case ShapeTypes.RIGHT_BRACE /* 93 */:
                        break;
                    default:
                        break;
                }
            }
            throw new IllegalArgumentException("Invalid char (" + cCharAt + ") found at index (" + i + ") in sheet name '" + str + "'");
        }
        if (str.charAt(0) == '\'' || str.charAt(length - 1) == '\'') {
            throw new IllegalArgumentException("Invalid sheet name '" + str + "'. Sheet names must not begin or end with (').");
        }
    }

    public static void validateSheetState(int i) {
        if (i == 0 || i == 1 || i == 2) {
            return;
        }
        throw new IllegalArgumentException("Ivalid sheet state : " + i + "\nSheet state must beone of the Workbook.SHEET_STATE_* constants");
    }
}
