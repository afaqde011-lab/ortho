package it.orsozoxi.android.orsonotes.db;

import android.content.res.AssetManager;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes5.dex */
public abstract class SqlParser {
    public static List<String> parseSqlFile(String str, AssetManager assetManager) throws IOException {
        InputStream inputStreamOpen = assetManager.open(str);
        try {
            return parseSqlFile(inputStreamOpen);
        } finally {
            inputStreamOpen.close();
        }
    }

    public static List<String> parseSqlFile(InputStream inputStream) {
        return splitSqlScript(removeComments(inputStream), ';');
    }

    private static String removeComments(InputStream inputStream) throws IOException {
        StringBuilder sb = new StringBuilder();
        InputStreamReader inputStreamReader = new InputStreamReader(inputStream);
        try {
            BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
            while (true) {
                String str = null;
                while (true) {
                    try {
                        String line = bufferedReader.readLine();
                        if (line != null) {
                            String strTrim = line.trim();
                            if (str == null) {
                                if (strTrim.startsWith("/*")) {
                                    if (!strTrim.endsWith("}")) {
                                        str = "/*";
                                    }
                                } else if (strTrim.startsWith("{")) {
                                    if (!strTrim.endsWith("}")) {
                                        str = "{";
                                    }
                                } else if (!strTrim.startsWith("--") && !strTrim.equals("")) {
                                    sb.append(" ");
                                    sb.append(strTrim);
                                }
                            } else if (str.equals("/*")) {
                                if (strTrim.endsWith("*/")) {
                                    break;
                                }
                            } else if (str.equals("{") && strTrim.endsWith("}")) {
                                break;
                            }
                        } else {
                            bufferedReader.close();
                            inputStreamReader.close();
                            return sb.toString();
                        }
                    } catch (Throwable th) {
                        bufferedReader.close();
                        throw th;
                    }
                }
            }
        } catch (Throwable th2) {
            inputStreamReader.close();
            throw th2;
        }
    }

    private static List<String> splitSqlScript(String str, char c) {
        ArrayList arrayList = new ArrayList();
        StringBuilder sb = new StringBuilder();
        char[] charArray = str.toCharArray();
        boolean z = false;
        for (int i = 0; i < str.length(); i++) {
            char c2 = charArray[i];
            if (c2 == '\'') {
                z = !z;
            }
            if (c2 == c && !z) {
                if (sb.length() > 0) {
                    arrayList.add(sb.toString().trim());
                    sb = new StringBuilder();
                }
            } else {
                sb.append(c2);
            }
        }
        if (sb.length() > 0) {
            arrayList.add(sb.toString().trim());
        }
        return arrayList;
    }
}
