package com.app.orsozoxi.Adapters;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class DBAdapter {
    public static final String[] PROJECTION_ALL = {"id", "message"};
    private static final String create = "create table logingcm(id integer primary key autoincrement ,message Text,imagelink Text);";
    public static final String databasename = "dbexgcm";
    private static final int dbversion = 1;
    public static final String id = "id";
    public static final String imagelink = "imagelink";
    public static final String message = "message";
    public static final String tablename = "logingcm";
    private final Context context;
    private SQLiteDatabase db;
    private DbHelper helper;

    public class DbHelper extends SQLiteOpenHelper {
        public DbHelper(Context context) {
            super(context, DBAdapter.databasename, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(DBAdapter.create);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.w("Login DB", "upgrading database from" + i + TypedValues.TransitionType.S_TO + i2 + "which destroy all data");
            if (i == 1) {
                sQLiteDatabase.execSQL("DROP TABLE IF EXIST LOGIN ");
            }
            onCreate(sQLiteDatabase);
        }
    }

    public DBAdapter(Context context) {
        this.context = context;
        this.helper = new DbHelper(context);
    }

    public void close() {
        this.helper.close();
    }

    public void deleteall() {
        SQLiteDatabase writableDatabase = this.helper.getWritableDatabase();
        this.db = writableDatabase;
        writableDatabase.delete(tablename, null, null);
    }

    public void deleteone(int i) {
        SQLiteDatabase writableDatabase = this.helper.getWritableDatabase();
        this.db = writableDatabase;
        writableDatabase.delete(tablename, "id=" + i, null);
        this.db.close();
    }

    public void deleteone(String str) {
        SQLiteDatabase writableDatabase = this.helper.getWritableDatabase();
        this.db = writableDatabase;
        writableDatabase.delete(tablename, "message=" + str, null);
        this.db.close();
    }

    public Cursor fetchAll() {
        SQLiteDatabase writableDatabase = this.helper.getWritableDatabase();
        this.db = writableDatabase;
        return writableDatabase.rawQuery("SELECT * FROM logingcm", null);
    }

    public String fetchOne(String str) {
        SQLiteDatabase writableDatabase = this.helper.getWritableDatabase();
        this.db = writableDatabase;
        Cursor cursorRawQuery = writableDatabase.rawQuery("SELECT * FROM logingcm", null);
        if (!cursorRawQuery.moveToFirst()) {
            return "";
        }
        while (!cursorRawQuery.getString(1).equals(str)) {
            if (!cursorRawQuery.moveToNext()) {
                return "";
            }
        }
        return cursorRawQuery.getString(0);
    }

    public long insert(String str, String str2) {
        this.db = this.helper.getWritableDatabase();
        ContentValues contentValues = new ContentValues();
        contentValues.put("message", str);
        contentValues.put(imagelink, str2);
        return this.db.insert(tablename, null, contentValues);
    }

    public DBAdapter open() throws SQLException {
        return this;
    }
}
