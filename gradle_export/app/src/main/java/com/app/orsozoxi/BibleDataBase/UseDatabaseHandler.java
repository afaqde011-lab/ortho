package com.app.orsozoxi.BibleDataBase;

import android.content.Context;
import android.database.Cursor;
import android.util.Log;
import com.app.orsozoxi.Others.Util;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import net.zetetic.database.DatabaseErrorHandler;
import net.zetetic.database.sqlcipher.SQLiteDatabase;
import net.zetetic.database.sqlcipher.SQLiteDatabaseHook;
import net.zetetic.database.sqlcipher.SQLiteOpenHelper;

/* JADX INFO: loaded from: classes3.dex */
public class UseDatabaseHandler extends SQLiteOpenHelper {
    private static final String DATABASE_NAME = "Bible_new2024";
    private static final int DATABASE_VERSION = 2;
    private static final String KEY_BOOK_CHAPTER_AYAH = "ayah_name";
    private static final String KEY_BOOK_CHAPTER_AYAH_INDEX = "ayah_index";
    private static final String KEY_BOOK_CHAPTER_AYAH_NORMALIZED = "ayah_name_normalized";
    private static final String KEY_BOOK_CHAPTER_INDEX = "chapter_index";
    private static final String KEY_BOOK_CHAPTER_NAME = "chapter_name";
    private static final String KEY_BOOK_INDEX = "book_index";
    private static final String KEY_BOOK_NAME = "book_name";
    private static final String KEY_ID = "id";
    private static final String TABLE_CONTACTS = "bible";
    private static SQLiteDatabase db;
    private static UseDatabaseHandler instance;
    private final Context ctx;

    @Override // net.zetetic.database.sqlcipher.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
    }

    public UseDatabaseHandler(Context context, String str) {
        super(context, context.getApplicationInfo().dataDir + "/database_v2_/Bible_new2024", str, (SQLiteDatabase.CursorFactory) null, 2, 1, (DatabaseErrorHandler) null, (SQLiteDatabaseHook) null, false);
        this.ctx = context;
    }

    public static synchronized UseDatabaseHandler getInstance(Context context, String str) {
        if (instance == null) {
            instance = new UseDatabaseHandler(context, str);
        }
        return instance;
    }

    public void open(String str) {
        try {
            if (instance == null) {
                instance = new UseDatabaseHandler(this.ctx, str);
            }
            db = instance.getWritableDatabase();
        } catch (Exception unused) {
        }
    }

    @Override // net.zetetic.database.sqlcipher.SQLiteOpenHelper, androidx.sqlite.db.SupportSQLiteOpenHelper, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        SQLiteDatabase sQLiteDatabase = db;
        if (sQLiteDatabase == null || !sQLiteDatabase.isOpen()) {
            return;
        }
        db.close();
    }

    @Override // net.zetetic.database.sqlcipher.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        sQLiteDatabase.execSQL("DROP TABLE IF EXISTS bible");
        onCreate(sQLiteDatabase);
    }

    private String[] getSearchPattern(String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(str);
        String[] strArrSplit = str.split(" ");
        if (strArrSplit.length > 2) {
            int i = 0;
            while (i < strArrSplit.length - 1) {
                StringBuilder sb = new StringBuilder();
                sb.append(strArrSplit[i]);
                sb.append(" ");
                i++;
                sb.append(strArrSplit[i]);
                arrayList.add(sb.toString());
            }
        } else if (strArrSplit.length == 2) {
            for (String str2 : strArrSplit) {
                arrayList.add(str2);
            }
        }
        int size = arrayList.size();
        String[] strArr = new String[size];
        for (int i2 = 0; i2 < size; i2++) {
            strArr[i2] = "%" + ((String) arrayList.get(i2)) + "%";
            StringBuilder sb2 = new StringBuilder("key=");
            sb2.append(strArr[i2]);
            Log.d("result", sb2.toString());
        }
        return strArr;
    }

    public List<BibleDataBase> getSearchResult(String str) {
        String[] strArrSplit = str.split(" ");
        ArrayList arrayList = new ArrayList();
        String[] searchPattern = getSearchPattern(str);
        String str2 = "SELECT  * FROM bible WHERE ayah_name_normalized LIKE ?";
        if (searchPattern.length > 1) {
            if (strArrSplit.length == 2) {
                str2 = "SELECT  * FROM bible WHERE ayah_name_normalized LIKE ? OR (ayah_name_normalized LIKE ? AND ayah_name_normalized LIKE ? )";
            } else {
                for (int i = 1; i < searchPattern.length; i++) {
                    str2 = str2 + " AND ayah_name_normalized LIKE ?";
                }
            }
        }
        Cursor cursorRawQuery = db.rawQuery(str2, searchPattern);
        if (cursorRawQuery.moveToFirst()) {
            do {
                BibleDataBase bibleDataBase = new BibleDataBase();
                bibleDataBase.setBookIndex(Integer.parseInt(cursorRawQuery.getString(1)));
                bibleDataBase.setBookName(cursorRawQuery.getString(2));
                bibleDataBase.setChapterIndex(Integer.parseInt(cursorRawQuery.getString(3)));
                bibleDataBase.setChapterName(cursorRawQuery.getString(4));
                bibleDataBase.setAyahIndex(Integer.parseInt(cursorRawQuery.getString(5)));
                bibleDataBase.setAyah(cursorRawQuery.getString(6));
                bibleDataBase.setAyahNormalized(cursorRawQuery.getString(7));
                arrayList.add(bibleDataBase);
            } while (cursorRawQuery.moveToNext());
        }
        cursorRawQuery.close();
        return arrayList;
    }

    public List<BibleDataBase> getSearchResult(String str, int i) {
        String[] strArrSplit = str.split(" ");
        ArrayList arrayList = new ArrayList();
        String[] searchPattern = getSearchPattern(str);
        String str2 = "SELECT  * FROM bible WHERE book_index = " + i + " AND ( ayah_name_normalized LIKE ?";
        if (searchPattern.length > 1) {
            if (strArrSplit.length == 2) {
                str2 = str2 + " OR (ayah_name_normalized LIKE ? AND ayah_name_normalized LIKE ? )";
            } else {
                for (int i2 = 1; i2 < searchPattern.length; i2++) {
                    str2 = str2 + " AND ayah_name_normalized LIKE ?";
                }
            }
        }
        Cursor cursorRawQuery = db.rawQuery(str2 + " )", searchPattern);
        if (cursorRawQuery.moveToFirst()) {
            do {
                BibleDataBase bibleDataBase = new BibleDataBase();
                bibleDataBase.setBookIndex(Integer.parseInt(cursorRawQuery.getString(1)));
                bibleDataBase.setBookName(cursorRawQuery.getString(2));
                bibleDataBase.setChapterIndex(Integer.parseInt(cursorRawQuery.getString(3)));
                bibleDataBase.setChapterName(cursorRawQuery.getString(4));
                bibleDataBase.setAyahIndex(Integer.parseInt(cursorRawQuery.getString(5)));
                bibleDataBase.setAyah(cursorRawQuery.getString(6));
                bibleDataBase.setAyahNormalized(cursorRawQuery.getString(7));
                arrayList.add(bibleDataBase);
            } while (cursorRawQuery.moveToNext());
        }
        cursorRawQuery.close();
        return arrayList;
    }

    public List<BibleDataBase> getSearchResult(String str, boolean z) {
        String strConcat;
        String[] strArrSplit = str.split(" ");
        ArrayList arrayList = new ArrayList();
        String[] searchPattern = getSearchPattern(str);
        if (z) {
            strConcat = "SELECT  * FROM bible WHERE book_index < 46 AND ( ayah_name_normalized LIKE ?";
        } else {
            strConcat = "SELECT  * FROM bible WHERE book_index > 45 AND ( ayah_name_normalized LIKE ?";
        }
        if (searchPattern.length > 1) {
            if (strArrSplit.length == 2) {
                strConcat = strConcat.concat(" OR (ayah_name_normalized LIKE ? AND ayah_name_normalized LIKE ? )");
            } else {
                for (int i = 1; i < searchPattern.length; i++) {
                    strConcat = strConcat + " AND ayah_name_normalized LIKE ? ";
                }
            }
        }
        String str2 = strConcat + " )";
        Log.d(Util.TAG, str2);
        Cursor cursorRawQuery = db.rawQuery(str2, searchPattern);
        if (cursorRawQuery.moveToFirst()) {
            do {
                BibleDataBase bibleDataBase = new BibleDataBase();
                bibleDataBase.setBookIndex(Integer.parseInt(cursorRawQuery.getString(1)));
                bibleDataBase.setBookName(cursorRawQuery.getString(2));
                bibleDataBase.setChapterIndex(Integer.parseInt(cursorRawQuery.getString(3)));
                bibleDataBase.setChapterName(cursorRawQuery.getString(4));
                bibleDataBase.setAyahIndex(Integer.parseInt(cursorRawQuery.getString(5)));
                bibleDataBase.setAyah(cursorRawQuery.getString(6));
                bibleDataBase.setAyahNormalized(cursorRawQuery.getString(7));
                arrayList.add(bibleDataBase);
            } while (cursorRawQuery.moveToNext());
        }
        cursorRawQuery.close();
        return arrayList;
    }

    public List<BibleDataBase> getChapter(int i, int i2) {
        ArrayList arrayList = new ArrayList();
        Cursor cursorRawQuery = db.rawQuery("SELECT  * FROM bible WHERE book_index =? AND chapter_index =?", new String[]{i + "", i2 + ""});
        if (cursorRawQuery.moveToFirst()) {
            do {
                BibleDataBase bibleDataBase = new BibleDataBase();
                bibleDataBase.setBookIndex(Integer.parseInt(cursorRawQuery.getString(1)));
                bibleDataBase.setBookName(cursorRawQuery.getString(2));
                bibleDataBase.setChapterIndex(Integer.parseInt(cursorRawQuery.getString(3)));
                bibleDataBase.setChapterName(cursorRawQuery.getString(4));
                bibleDataBase.setAyahIndex(Integer.parseInt(cursorRawQuery.getString(5)));
                bibleDataBase.setAyah(cursorRawQuery.getString(6));
                arrayList.add(bibleDataBase);
            } while (cursorRawQuery.moveToNext());
        }
        cursorRawQuery.close();
        return arrayList;
    }

    public void CopyDataBaseFromAsset(String str) throws IOException {
        InputStream inputStreamOpen = this.ctx.getAssets().open("mybible/Bible_new2024");
        String str2 = str + DATABASE_NAME;
        File file = new File(this.ctx.getApplicationInfo().dataDir + "/database_v2_");
        if (!file.exists()) {
            file.mkdir();
            if (!new File(file.getAbsolutePath().toString() + "/" + str2).exists()) {
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(str2);
                    byte[] bArr = new byte[1024];
                    while (true) {
                        int i = inputStreamOpen.read(bArr);
                        if (i <= 0) {
                            break;
                        } else {
                            fileOutputStream.write(bArr, 0, i);
                        }
                    }
                    Log.e("sample", "Bible_new2024 Completed");
                    fileOutputStream.flush();
                    fileOutputStream.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        } else {
            Log.e("sample", "Bible_new2024 Already exist");
        }
        inputStreamOpen.close();
    }
}
