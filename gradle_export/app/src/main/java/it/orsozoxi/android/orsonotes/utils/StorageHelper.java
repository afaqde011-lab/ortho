package it.orsozoxi.android.orsonotes.utils;

import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.StatFs;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import android.widget.Toast;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Attachment;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URL;
import java.security.InvalidParameterException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Locale;
import org.apache.commons.io.FileUtils;
import org.apache.commons.io.IOUtils;

/* JADX INFO: loaded from: classes5.dex */
public abstract class StorageHelper {
    public static boolean checkStorage() {
        boolean z;
        boolean z2;
        String externalStorageState = Environment.getExternalStorageState();
        externalStorageState.getClass();
        if (!externalStorageState.equals("mounted")) {
            if (externalStorageState.equals("mounted_ro")) {
                z2 = false;
                z = true;
            } else {
                z = false;
            }
            return !z && z2;
        }
        z = true;
        z2 = z;
        if (z) {
        }
    }

    public static File getOrCreateExternalStoragePublicDir() {
        File externalStoragePublicDir = getExternalStoragePublicDir();
        if (!externalStoragePublicDir.exists()) {
            externalStoragePublicDir.mkdirs();
        }
        return externalStoragePublicDir;
    }

    public static File getExternalStoragePublicDir() {
        StringBuilder sb = new StringBuilder();
        sb.append(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS));
        String str = File.separator;
        sb.append(str);
        sb.append(Constants.PREFS_NAME);
        sb.append(str);
        return new File(sb.toString());
    }

    public static File getAttachmentDir() {
        return OrsoNotes.getAppContext().getExternalFilesDir(null);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x008e A[Catch: IOException -> 0x0089, TRY_LEAVE, TryCatch #4 {IOException -> 0x0089, blocks: (B:36:0x0085, B:40:0x008e), top: B:58:0x0085 }] */
    /* JADX WARN: Code duplicated, block: B:49:0x00a0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x00a2 A[Catch: IOException -> 0x009e, TRY_LEAVE, TryCatch #11 {IOException -> 0x009e, blocks: (B:46:0x009a, B:50:0x00a2), top: B:61:0x009a }] */
    /* JADX WARN: Code duplicated, block: B:58:0x0085 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x009a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:? A[RETURN, SYNTHETIC] */
    public static File createExternalStoragePrivateFile(Context context, Uri uri, String str) throws Throwable {
        FileOutputStream fileOutputStream;
        InputStream inputStreamOpenInputStream;
        InputStream inputStream = null;
        file = null;
        File file = null;
        if (!checkStorage()) {
            Toast.makeText(context, context.getString(R.string.storage_not_available), 0).show();
            return null;
        }
        File fileCreateNewAttachmentFile = createNewAttachmentFile(context, str);
        try {
            inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            try {
                fileOutputStream = new FileOutputStream(fileCreateNewAttachmentFile);
                try {
                    copyFile(inputStreamOpenInputStream, fileOutputStream);
                    if (inputStreamOpenInputStream != null) {
                        try {
                            inputStreamOpenInputStream.close();
                        } catch (IOException e) {
                            e = e;
                            LogDelegate.e("Error closing streams", e);
                            return fileCreateNewAttachmentFile;
                        }
                    }
                    fileOutputStream.close();
                    return fileCreateNewAttachmentFile;
                } catch (IOException unused) {
                    try {
                        try {
                            try {
                                FileUtils.copyFile(new File(FileHelper.getPath(context, uri)), fileCreateNewAttachmentFile);
                            } catch (IOException e2) {
                                LogDelegate.e("Error writing " + fileCreateNewAttachmentFile, e2);
                                if (inputStreamOpenInputStream != null) {
                                    try {
                                        inputStreamOpenInputStream.close();
                                    } catch (IOException e3) {
                                        e = e3;
                                        fileCreateNewAttachmentFile = file;
                                        LogDelegate.e("Error closing streams", e);
                                        return fileCreateNewAttachmentFile;
                                    }
                                }
                                if (fileOutputStream != null) {
                                    return file;
                                }
                                fileOutputStream.close();
                                return file;
                            }
                        } catch (Throwable th) {
                            th = th;
                            inputStream = inputStreamOpenInputStream;
                            inputStreamOpenInputStream = inputStream;
                            if (inputStreamOpenInputStream != null) {
                                try {
                                    inputStreamOpenInputStream.close();
                                    if (fileOutputStream != null) {
                                        fileOutputStream.close();
                                    }
                                } catch (IOException e4) {
                                    LogDelegate.e("Error closing streams", e4);
                                    throw th;
                                }
                            } else if (fileOutputStream != null) {
                                fileOutputStream.close();
                            }
                            throw th;
                        }
                    } catch (IOException e5) {
                        LogDelegate.e("Error writing " + fileCreateNewAttachmentFile, e5);
                        if (inputStreamOpenInputStream != null) {
                            inputStreamOpenInputStream.close();
                        }
                        if (fileOutputStream != null) {
                            return file;
                        }
                        fileOutputStream.close();
                        return file;
                    } catch (NullPointerException unused2) {
                        FileUtils.copyFile(new File(uri.getPath()), fileCreateNewAttachmentFile);
                    }
                    file = fileCreateNewAttachmentFile;
                    if (inputStreamOpenInputStream != null) {
                        inputStreamOpenInputStream.close();
                    }
                    if (fileOutputStream != null) {
                        return file;
                    }
                    fileOutputStream.close();
                    return file;
                } catch (Throwable th2) {
                    th = th2;
                    if (inputStreamOpenInputStream != null) {
                        inputStreamOpenInputStream.close();
                        if (fileOutputStream != null) {
                            fileOutputStream.close();
                        }
                    } else if (fileOutputStream != null) {
                        fileOutputStream.close();
                    }
                    throw th;
                }
            } catch (IOException unused3) {
                fileOutputStream = null;
                FileUtils.copyFile(new File(FileHelper.getPath(context, uri)), fileCreateNewAttachmentFile);
                file = fileCreateNewAttachmentFile;
                if (inputStreamOpenInputStream != null) {
                    inputStreamOpenInputStream.close();
                }
                if (fileOutputStream != null) {
                    return file;
                }
                fileOutputStream.close();
                return file;
            } catch (Throwable th3) {
                th = th3;
                fileOutputStream = null;
                inputStream = inputStreamOpenInputStream;
                inputStreamOpenInputStream = inputStream;
                if (inputStreamOpenInputStream != null) {
                    inputStreamOpenInputStream.close();
                    if (fileOutputStream != null) {
                        fileOutputStream.close();
                    }
                } else if (fileOutputStream != null) {
                    fileOutputStream.close();
                }
                throw th;
            }
        } catch (IOException unused4) {
            inputStreamOpenInputStream = null;
        } catch (Throwable th4) {
            th = th4;
            fileOutputStream = null;
            inputStreamOpenInputStream = inputStream;
            if (inputStreamOpenInputStream != null) {
                inputStreamOpenInputStream.close();
                if (fileOutputStream != null) {
                    fileOutputStream.close();
                }
            } else if (fileOutputStream != null) {
                fileOutputStream.close();
            }
            throw th;
        }
    }

    public static boolean copyFile(InputStream inputStream, OutputStream outputStream) {
        try {
            IOUtils.copy(inputStream, outputStream);
            return true;
        } catch (IOException e) {
            LogDelegate.e("Error copying file", e);
            return false;
        }
    }

    public static boolean deleteExternalStoragePrivateFile(Context context, String str) {
        if (!checkStorage()) {
            Toast.makeText(context, context.getString(R.string.storage_not_available), 0).show();
            return false;
        }
        return new File(context.getExternalFilesDir(null), str).delete();
    }

    public static boolean delete(Context context, String str) {
        if (!checkStorage()) {
            Toast.makeText(context, context.getString(R.string.storage_not_available), 0).show();
            return false;
        }
        try {
            FileUtils.forceDelete(new File(str));
            return true;
        } catch (IOException e) {
            LogDelegate.e("Can't delete '" + str + "': " + e.getMessage());
            return false;
        }
    }

    public static File createNewAttachmentFile(Context context, String str) {
        if (checkStorage()) {
            return new File(context.getExternalFilesDir(null), createNewAttachmentName(str));
        }
        return null;
    }

    private static synchronized String createNewAttachmentName(String str) {
        StringBuilder sb;
        String str2 = new SimpleDateFormat("ddMMyyHHmmss").format(Calendar.getInstance().getTime());
        sb = new StringBuilder();
        sb.append(str2);
        if (str == null) {
            str = "";
        }
        sb.append(str);
        return sb.toString();
    }

    public static File getCacheDir(Context context) {
        File externalCacheDir = context.getExternalCacheDir();
        if (!externalCacheDir.exists()) {
            externalCacheDir.mkdirs();
        }
        return externalCacheDir;
    }

    public static File getExternalStoragePublicDir(Context context) {
        StringBuilder sb = new StringBuilder();
        sb.append(getStoragePath(context));
        String str = File.separator;
        sb.append(str);
        sb.append("OrsozoxiNotes");
        sb.append(str);
        File file = new File(sb.toString());
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    public static String getStoragePath(Context context) {
        if (Build.VERSION.SDK_INT >= 29) {
            return context.getExternalFilesDir(null).getPath();
        }
        return Environment.getExternalStorageDirectory().getPath();
    }

    public static File getBackupDir(Context context, String str) {
        File file = new File(getExternalStoragePublicDir(context), str);
        if (!file.exists() && file.mkdirs()) {
            createNoMediaFile(file);
        }
        return file;
    }

    private static void createNoMediaFile(File file) {
        try {
            new File(file, ".nomedia").createNewFile();
        } catch (IOException unused) {
            LogDelegate.e("Error creating .nomedia file into backup folder");
        }
    }

    public static File getSharedPreferencesFile(Context context) {
        return new File(context.getFilesDir().getParentFile() + System.getProperty("file.separator") + "shared_prefs" + System.getProperty("file.separator") + context.getApplicationContext().getPackageName() + "_preferences.xml");
    }

    public static long getSize(File file) {
        long blockSizeLong;
        try {
            blockSizeLong = new StatFs(file.getAbsolutePath()).getBlockSizeLong();
        } catch (NoSuchMethodError e) {
            LogDelegate.e("Mysterious error", e);
            blockSizeLong = 0;
        }
        return getSize(file, blockSizeLong);
    }

    private static long getSize(File file, long j) {
        long length;
        long length2 = 0;
        if (j == 0) {
            throw new InvalidParameterException("Blocksize can't be 0");
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            length2 = file.length();
            for (File file2 : fileArrListFiles) {
                if (file2.isDirectory()) {
                    length = getSize(file2, j);
                } else {
                    length = ((file2.length() / j) + 1) * j;
                }
                length2 += length;
            }
        }
        return length2;
    }

    public static String getMimeType(Context context, Uri uri) {
        String type = context.getContentResolver().getType(uri);
        return type == null ? getMimeType(uri.toString()) : type;
    }

    public static String getMimeType(String str) {
        String fileExtensionFromUrl = MimeTypeMap.getFileExtensionFromUrl(str);
        if (fileExtensionFromUrl != null) {
            return MimeTypeMap.getSingleton().getMimeTypeFromExtension(fileExtensionFromUrl);
        }
        return null;
    }

    public static String getMimeTypeInternal(Context context, Uri uri) {
        return getMimeTypeInternal(context, getMimeType(context, uri));
    }

    public static String getMimeTypeInternal(Context context, String str) {
        if (str == null) {
            return str;
        }
        if (!str.contains("image/")) {
            if (str.contains("audio/")) {
                return "audio/amr";
            }
            return str.contains("video/") ? "video/mp4" : "file/*";
        }
        return "image/jpeg";
    }

    public static Attachment createAttachmentFromUri(Context context, Uri uri) {
        return createAttachmentFromUri(context, uri, false);
    }

    public static Attachment createAttachmentFromUri(Context context, Uri uri, boolean z) throws Throwable {
        File fileCreateExternalStoragePrivateFile;
        String nameFromUri = FileHelper.getNameFromUri(context, uri);
        String lowerCase = FileHelper.getFileExtension(FileHelper.getNameFromUri(context, uri)).toLowerCase(Locale.getDefault());
        if (z) {
            fileCreateExternalStoragePrivateFile = createNewAttachmentFile(context, lowerCase);
            try {
                FileUtils.moveFile(new File(uri.getPath()), fileCreateExternalStoragePrivateFile);
            } catch (IOException unused) {
                LogDelegate.e("Can't move file " + uri.getPath());
            }
        } else {
            fileCreateExternalStoragePrivateFile = createExternalStoragePrivateFile(context, uri, lowerCase);
        }
        if (fileCreateExternalStoragePrivateFile == null) {
            return null;
        }
        Attachment attachment = new Attachment(Uri.fromFile(fileCreateExternalStoragePrivateFile), getMimeTypeInternal(context, uri));
        attachment.setName(nameFromUri);
        attachment.setSize(fileCreateExternalStoragePrivateFile.length());
        return attachment;
    }

    public static File createNewAttachmentFileFromHttp(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return getFromHttp(str, createNewAttachmentFile(context, FileHelper.getFileExtension(str)));
    }

    public static File getFromHttp(String str, File file) throws IOException {
        FileUtils.copyURLToFile(new URL(str), file);
        return file;
    }
}
