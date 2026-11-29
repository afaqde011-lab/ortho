package net.lingala.zip4j.util;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.HashMap;
import net.lingala.zip4j.core.HeaderWriter;
import net.lingala.zip4j.exception.ZipException;
import net.lingala.zip4j.io.SplitOutputStream;
import net.lingala.zip4j.model.FileHeader;
import net.lingala.zip4j.model.ZipModel;
import net.lingala.zip4j.progress.ProgressMonitor;

/* JADX INFO: loaded from: classes6.dex */
public class ArchiveMaintainer {
    public HashMap removeZipFile(final ZipModel zipModel, final FileHeader fileHeader, final ProgressMonitor progressMonitor, boolean z) throws ZipException {
        if (z) {
            new Thread(InternalZipConstants.THREAD_NAME) { // from class: net.lingala.zip4j.util.ArchiveMaintainer.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    try {
                        ArchiveMaintainer.this.initRemoveZipFile(zipModel, fileHeader, progressMonitor);
                        progressMonitor.endProgressMonitorSuccess();
                    } catch (ZipException unused) {
                    }
                }
            }.start();
            return null;
        }
        HashMap mapInitRemoveZipFile = initRemoveZipFile(zipModel, fileHeader, progressMonitor);
        progressMonitor.endProgressMonitorSuccess();
        return mapInitRemoveZipFile;
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 9691. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    public java.util.HashMap initRemoveZipFile(net.lingala.zip4j.model.ZipModel r28, net.lingala.zip4j.model.FileHeader r29, net.lingala.zip4j.progress.ProgressMonitor r30) throws net.lingala.zip4j.exception.ZipException {
        /*
            Method dump skipped, instruction units count: 969
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: net.lingala.zip4j.util.ArchiveMaintainer.initRemoveZipFile(net.lingala.zip4j.model.ZipModel, net.lingala.zip4j.model.FileHeader, net.lingala.zip4j.progress.ProgressMonitor):java.util.HashMap");
    }

    private void restoreFileName(File file, String str) throws ZipException {
        if (file.delete()) {
            if (!new File(str).renameTo(file)) {
                throw new ZipException("cannot rename modified zip file");
            }
            return;
        }
        throw new ZipException("cannot delete old zip file");
    }

    private void copyFile(RandomAccessFile randomAccessFile, OutputStream outputStream, long j, long j2, ProgressMonitor progressMonitor) throws ZipException {
        byte[] bArr;
        if (randomAccessFile == null || outputStream == null) {
            throw new ZipException("input or output stream is null, cannot copy file");
        }
        long j3 = 0;
        if (j < 0) {
            throw new ZipException("starting offset is negative, cannot copy file");
        }
        if (j2 < 0) {
            throw new ZipException("end offset is negative, cannot copy file");
        }
        if (j > j2) {
            throw new ZipException("start offset is greater than end offset, cannot copy file");
        }
        if (j == j2) {
            return;
        }
        if (progressMonitor.isCancelAllTasks()) {
            progressMonitor.setResult(3);
            progressMonitor.setState(0);
            return;
        }
        try {
            randomAccessFile.seek(j);
            long j4 = j2 - j;
            if (j4 < PlaybackStateCompat.ACTION_SKIP_TO_QUEUE_ITEM) {
                bArr = new byte[(int) j4];
            } else {
                bArr = new byte[4096];
            }
            while (true) {
                int i = randomAccessFile.read(bArr);
                if (i == -1) {
                    return;
                }
                outputStream.write(bArr, 0, i);
                long j5 = i;
                progressMonitor.updateWorkCompleted(j5);
                if (progressMonitor.isCancelAllTasks()) {
                    progressMonitor.setResult(3);
                    return;
                }
                j3 += j5;
                if (j3 == j4) {
                    return;
                }
                if (((long) bArr.length) + j3 > j4) {
                    bArr = new byte[(int) (j4 - j3)];
                }
            }
        } catch (IOException e) {
            throw new ZipException(e);
        } catch (Exception e2) {
            throw new ZipException(e2);
        }
    }

    private RandomAccessFile createFileHandler(ZipModel zipModel, String str) throws ZipException {
        if (zipModel == null || !Zip4jUtil.isStringNotNullAndNotEmpty(zipModel.getZipFile())) {
            throw new ZipException("input parameter is null in getFilePointer, cannot create file handler to remove file");
        }
        try {
            return new RandomAccessFile(new File(zipModel.getZipFile()), str);
        } catch (FileNotFoundException e) {
            throw new ZipException(e);
        }
    }

    public void mergeSplitZipFiles(final ZipModel zipModel, final File file, final ProgressMonitor progressMonitor, boolean z) throws Throwable {
        if (z) {
            new Thread(InternalZipConstants.THREAD_NAME) { // from class: net.lingala.zip4j.util.ArchiveMaintainer.2
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() throws Throwable {
                    try {
                        ArchiveMaintainer.this.initMergeSplitZipFile(zipModel, file, progressMonitor);
                    } catch (ZipException unused) {
                    }
                }
            }.start();
        } else {
            initMergeSplitZipFile(zipModel, file, progressMonitor);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:27:0x007f  */
    public void initMergeSplitZipFile(ZipModel zipModel, File file, ProgressMonitor progressMonitor) throws Throwable {
        RandomAccessFile randomAccessFile;
        ProgressMonitor progressMonitor2;
        int i;
        if (zipModel == null) {
            ZipException zipException = new ZipException("one of the input parameters is null, cannot merge split zip file");
            progressMonitor.endProgressMonitorError(zipException);
            throw zipException;
        }
        if (!zipModel.isSplitArchive()) {
            ZipException zipException2 = new ZipException("archive not a split zip file");
            progressMonitor.endProgressMonitorError(zipException2);
            throw zipException2;
        }
        ArrayList arrayList = new ArrayList();
        OutputStream outputStream = null;
        RandomAccessFile randomAccessFileCreateSplitZipFileHandler = null;
        outputStream = null;
        try {
            try {
                try {
                    int noOfThisDisk = zipModel.getEndCentralDirRecord().getNoOfThisDisk();
                    if (noOfThisDisk <= 0) {
                        progressMonitor2 = progressMonitor;
                        try {
                            throw new ZipException("corrupt zip model, archive not a split zip file");
                        } catch (IOException e) {
                            e = e;
                        } catch (Exception e2) {
                            e = e2;
                            progressMonitor2.endProgressMonitorError(e);
                            throw new ZipException(e);
                        }
                    } else {
                        OutputStream outputStreamPrepareOutputStreamForMerge = prepareOutputStreamForMerge(file);
                        long j = 0;
                        long jLongValue = 0;
                        boolean z = false;
                        int i2 = 0;
                        while (true) {
                            if (i2 <= noOfThisDisk) {
                                try {
                                    try {
                                        randomAccessFileCreateSplitZipFileHandler = createSplitZipFileHandler(zipModel, i2);
                                        int i3 = i2;
                                        Long l = new Long(randomAccessFileCreateSplitZipFileHandler.length());
                                        if (i3 == 0) {
                                            try {
                                                if (zipModel.getCentralDirectory() == null || zipModel.getCentralDirectory().getFileHeaders() == null || zipModel.getCentralDirectory().getFileHeaders().size() <= 0) {
                                                    i = 0;
                                                } else {
                                                    i = 4;
                                                    byte[] bArr = new byte[4];
                                                    randomAccessFileCreateSplitZipFileHandler.seek(j);
                                                    randomAccessFileCreateSplitZipFileHandler.read(bArr);
                                                    if (Raw.readIntLittleEndian(bArr, 0) == 134695760) {
                                                        z = true;
                                                    } else {
                                                        i = 0;
                                                    }
                                                }
                                            } catch (IOException e3) {
                                                e = e3;
                                                progressMonitor2 = progressMonitor;
                                            } catch (Exception e4) {
                                                e = e4;
                                                progressMonitor2 = progressMonitor;
                                                progressMonitor2.endProgressMonitorError(e);
                                                throw new ZipException(e);
                                            }
                                        } else {
                                            i = 0;
                                        }
                                        boolean z2 = z;
                                        if (i3 == noOfThisDisk) {
                                            l = new Long(zipModel.getEndCentralDirRecord().getOffsetOfStartOfCentralDir());
                                        }
                                        Long l2 = l;
                                        long j2 = i;
                                        long j3 = jLongValue;
                                        progressMonitor2 = progressMonitor;
                                        try {
                                            try {
                                                copyFile(randomAccessFileCreateSplitZipFileHandler, outputStreamPrepareOutputStreamForMerge, j2, l2.longValue(), progressMonitor2);
                                                jLongValue = j3 + (l2.longValue() - j2);
                                                if (progressMonitor2.isCancelAllTasks()) {
                                                    progressMonitor2.setResult(3);
                                                    progressMonitor2.setState(0);
                                                    if (outputStreamPrepareOutputStreamForMerge != null) {
                                                        try {
                                                            outputStreamPrepareOutputStreamForMerge.close();
                                                        } catch (IOException unused) {
                                                        }
                                                    }
                                                    if (randomAccessFileCreateSplitZipFileHandler != null) {
                                                        break;
                                                    } else {
                                                        return;
                                                    }
                                                }
                                                arrayList.add(l2);
                                                try {
                                                    randomAccessFileCreateSplitZipFileHandler.close();
                                                } catch (IOException unused2) {
                                                }
                                                z = z2;
                                                j = 0;
                                                i2 = i3 + 1;
                                            } catch (IOException e5) {
                                                e = e5;
                                                progressMonitor2.endProgressMonitorError(e);
                                                throw new ZipException(e);
                                            }
                                        } catch (Exception e6) {
                                            e = e6;
                                            progressMonitor2.endProgressMonitorError(e);
                                            throw new ZipException(e);
                                        }
                                    } catch (Throwable th) {
                                        th = th;
                                        randomAccessFile = randomAccessFileCreateSplitZipFileHandler;
                                        outputStream = outputStreamPrepareOutputStreamForMerge;
                                        if (outputStream != null) {
                                            try {
                                                outputStream.close();
                                            } catch (IOException unused3) {
                                            }
                                        }
                                        if (randomAccessFile != null) {
                                            try {
                                                randomAccessFile.close();
                                                throw th;
                                            } catch (IOException unused4) {
                                                throw th;
                                            }
                                        }
                                        throw th;
                                    }
                                } catch (IOException e7) {
                                    e = e7;
                                    progressMonitor2 = progressMonitor;
                                } catch (Exception e8) {
                                    e = e8;
                                    progressMonitor2 = progressMonitor;
                                }
                            } else {
                                long j4 = jLongValue;
                                ZipModel zipModel2 = (ZipModel) zipModel.clone();
                                zipModel2.getEndCentralDirRecord().setOffsetOfStartOfCentralDir(j4);
                                updateSplitZipModel(zipModel2, arrayList, z);
                                new HeaderWriter().finalizeZipFileWithoutValidations(zipModel2, outputStreamPrepareOutputStreamForMerge);
                                progressMonitor.endProgressMonitorSuccess();
                                if (outputStreamPrepareOutputStreamForMerge != null) {
                                    try {
                                        outputStreamPrepareOutputStreamForMerge.close();
                                    } catch (IOException unused5) {
                                    }
                                }
                                if (randomAccessFileCreateSplitZipFileHandler != null) {
                                    break;
                                } else {
                                    return;
                                }
                            }
                        }
                        try {
                            randomAccessFileCreateSplitZipFileHandler.close();
                            return;
                        } catch (IOException unused6) {
                            return;
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                    randomAccessFile = null;
                }
            } catch (IOException e9) {
                e = e9;
                progressMonitor2 = progressMonitor;
            } catch (Exception e10) {
                e = e10;
                progressMonitor2 = progressMonitor;
            }
            progressMonitor2.endProgressMonitorError(e);
            throw new ZipException(e);
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private RandomAccessFile createSplitZipFileHandler(ZipModel zipModel, int i) throws ZipException {
        String zipFile;
        if (zipModel == null) {
            throw new ZipException("zip model is null, cannot create split file handler");
        }
        if (i < 0) {
            throw new ZipException("invlaid part number, cannot create split file handler");
        }
        try {
            String zipFile2 = zipModel.getZipFile();
            if (i == zipModel.getEndCentralDirRecord().getNoOfThisDisk()) {
                zipFile = zipModel.getZipFile();
            } else if (i >= 9) {
                zipFile = zipFile2.substring(0, zipFile2.lastIndexOf(".")) + ".z" + (i + 1);
            } else {
                zipFile = zipFile2.substring(0, zipFile2.lastIndexOf(".")) + ".z0" + (i + 1);
            }
            File file = new File(zipFile);
            if (!Zip4jUtil.checkFileExists(file)) {
                throw new ZipException("split file does not exist: " + zipFile);
            }
            return new RandomAccessFile(file, InternalZipConstants.READ_MODE);
        } catch (FileNotFoundException e) {
            throw new ZipException(e);
        } catch (Exception e2) {
            throw new ZipException(e2);
        }
    }

    private OutputStream prepareOutputStreamForMerge(File file) throws ZipException {
        if (file == null) {
            throw new ZipException("outFile is null, cannot create outputstream");
        }
        try {
            return new FileOutputStream(file);
        } catch (FileNotFoundException e) {
            throw new ZipException(e);
        } catch (Exception e2) {
            throw new ZipException(e2);
        }
    }

    private void updateSplitZipModel(ZipModel zipModel, ArrayList arrayList, boolean z) throws ZipException {
        if (zipModel == null) {
            throw new ZipException("zip model is null, cannot update split zip model");
        }
        zipModel.setSplitArchive(false);
        updateSplitFileHeader(zipModel, arrayList, z);
        updateSplitEndCentralDirectory(zipModel);
        if (zipModel.isZip64Format()) {
            updateSplitZip64EndCentralDirLocator(zipModel, arrayList);
            updateSplitZip64EndCentralDirRec(zipModel, arrayList);
        }
    }

    private void updateSplitFileHeader(ZipModel zipModel, ArrayList arrayList, boolean z) throws ZipException {
        try {
            if (zipModel.getCentralDirectory() == null) {
                throw new ZipException("corrupt zip model - getCentralDirectory, cannot update split zip model");
            }
            int size = zipModel.getCentralDirectory().getFileHeaders().size();
            int i = z ? 4 : 0;
            for (int i2 = 0; i2 < size; i2++) {
                long jLongValue = 0;
                for (int i3 = 0; i3 < ((FileHeader) zipModel.getCentralDirectory().getFileHeaders().get(i2)).getDiskNumberStart(); i3++) {
                    jLongValue += ((Long) arrayList.get(i3)).longValue();
                }
                ((FileHeader) zipModel.getCentralDirectory().getFileHeaders().get(i2)).setOffsetLocalHeader((((FileHeader) zipModel.getCentralDirectory().getFileHeaders().get(i2)).getOffsetLocalHeader() + jLongValue) - ((long) i));
                ((FileHeader) zipModel.getCentralDirectory().getFileHeaders().get(i2)).setDiskNumberStart(0);
            }
        } catch (ZipException e) {
            throw e;
        } catch (Exception e2) {
            throw new ZipException(e2);
        }
    }

    private void updateSplitEndCentralDirectory(ZipModel zipModel) throws ZipException {
        try {
            if (zipModel == null) {
                throw new ZipException("zip model is null - cannot update end of central directory for split zip model");
            }
            if (zipModel.getCentralDirectory() == null) {
                throw new ZipException("corrupt zip model - getCentralDirectory, cannot update split zip model");
            }
            zipModel.getEndCentralDirRecord().setNoOfThisDisk(0);
            zipModel.getEndCentralDirRecord().setNoOfThisDiskStartOfCentralDir(0);
            zipModel.getEndCentralDirRecord().setTotNoOfEntriesInCentralDir(zipModel.getCentralDirectory().getFileHeaders().size());
            zipModel.getEndCentralDirRecord().setTotNoOfEntriesInCentralDirOnThisDisk(zipModel.getCentralDirectory().getFileHeaders().size());
        } catch (ZipException e) {
            throw e;
        } catch (Exception e2) {
            throw new ZipException(e2);
        }
    }

    private void updateSplitZip64EndCentralDirLocator(ZipModel zipModel, ArrayList arrayList) throws ZipException {
        if (zipModel == null) {
            throw new ZipException("zip model is null, cannot update split Zip64 end of central directory locator");
        }
        if (zipModel.getZip64EndCentralDirLocator() == null) {
            return;
        }
        zipModel.getZip64EndCentralDirLocator().setNoOfDiskStartOfZip64EndOfCentralDirRec(0);
        long jLongValue = 0;
        for (int i = 0; i < arrayList.size(); i++) {
            jLongValue += ((Long) arrayList.get(i)).longValue();
        }
        zipModel.getZip64EndCentralDirLocator().setOffsetZip64EndOfCentralDirRec(zipModel.getZip64EndCentralDirLocator().getOffsetZip64EndOfCentralDirRec() + jLongValue);
        zipModel.getZip64EndCentralDirLocator().setTotNumberOfDiscs(1);
    }

    private void updateSplitZip64EndCentralDirRec(ZipModel zipModel, ArrayList arrayList) throws ZipException {
        if (zipModel == null) {
            throw new ZipException("zip model is null, cannot update split Zip64 end of central directory record");
        }
        if (zipModel.getZip64EndCentralDirRecord() == null) {
            return;
        }
        zipModel.getZip64EndCentralDirRecord().setNoOfThisDisk(0);
        zipModel.getZip64EndCentralDirRecord().setNoOfThisDiskStartOfCentralDir(0);
        zipModel.getZip64EndCentralDirRecord().setTotNoOfEntriesInCentralDirOnThisDisk(zipModel.getEndCentralDirRecord().getTotNoOfEntriesInCentralDir());
        long jLongValue = 0;
        for (int i = 0; i < arrayList.size(); i++) {
            jLongValue += ((Long) arrayList.get(i)).longValue();
        }
        zipModel.getZip64EndCentralDirRecord().setOffsetStartCenDirWRTStartDiskNo(zipModel.getZip64EndCentralDirRecord().getOffsetStartCenDirWRTStartDiskNo() + jLongValue);
    }

    public void setComment(ZipModel zipModel, String str) throws Throwable {
        if (str == null) {
            throw new ZipException("comment is null, cannot update Zip file with comment");
        }
        if (zipModel == null) {
            throw new ZipException("zipModel is null, cannot update Zip file with comment");
        }
        byte[] bytes = str.getBytes();
        int length = str.length();
        if (Zip4jUtil.isSupportedCharset(InternalZipConstants.CHARSET_COMMENTS_DEFAULT)) {
            try {
                String str2 = new String(str.getBytes(InternalZipConstants.CHARSET_COMMENTS_DEFAULT), InternalZipConstants.CHARSET_COMMENTS_DEFAULT);
                byte[] bytes2 = str2.getBytes(InternalZipConstants.CHARSET_COMMENTS_DEFAULT);
                length = str2.length();
                str = str2;
                bytes = bytes2;
            } catch (UnsupportedEncodingException unused) {
                bytes = str.getBytes();
                length = str.length();
            }
        }
        if (length > 65535) {
            throw new ZipException("comment length exceeds maximum length");
        }
        zipModel.getEndCentralDirRecord().setComment(str);
        zipModel.getEndCentralDirRecord().setCommentBytes(bytes);
        zipModel.getEndCentralDirRecord().setCommentLength(length);
        SplitOutputStream splitOutputStream = null;
        try {
            try {
                HeaderWriter headerWriter = new HeaderWriter();
                SplitOutputStream splitOutputStream2 = new SplitOutputStream(zipModel.getZipFile());
                try {
                    if (zipModel.isZip64Format()) {
                        splitOutputStream2.seek(zipModel.getZip64EndCentralDirRecord().getOffsetStartCenDirWRTStartDiskNo());
                    } else {
                        splitOutputStream2.seek(zipModel.getEndCentralDirRecord().getOffsetOfStartOfCentralDir());
                    }
                    headerWriter.finalizeZipFileWithoutValidations(zipModel, splitOutputStream2);
                    try {
                        splitOutputStream2.close();
                    } catch (IOException unused2) {
                    }
                } catch (FileNotFoundException e) {
                    e = e;
                    throw new ZipException(e);
                } catch (IOException e2) {
                    e = e2;
                    throw new ZipException(e);
                } catch (Throwable th) {
                    th = th;
                    splitOutputStream = splitOutputStream2;
                    if (splitOutputStream != null) {
                        try {
                            splitOutputStream.close();
                        } catch (IOException unused3) {
                        }
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (FileNotFoundException e3) {
            e = e3;
        } catch (IOException e4) {
            e = e4;
        }
    }

    public void initProgressMonitorForRemoveOp(ZipModel zipModel, FileHeader fileHeader, ProgressMonitor progressMonitor) throws ZipException {
        if (zipModel == null || fileHeader == null || progressMonitor == null) {
            throw new ZipException("one of the input parameters is null, cannot calculate total work");
        }
        progressMonitor.setCurrentOperation(2);
        progressMonitor.setFileName(fileHeader.getFileName());
        progressMonitor.setTotalWork(calculateTotalWorkForRemoveOp(zipModel, fileHeader));
        progressMonitor.setState(1);
    }

    private long calculateTotalWorkForRemoveOp(ZipModel zipModel, FileHeader fileHeader) throws ZipException {
        return Zip4jUtil.getFileLengh(new File(zipModel.getZipFile())) - fileHeader.getCompressedSize();
    }

    public void initProgressMonitorForMergeOp(ZipModel zipModel, ProgressMonitor progressMonitor) throws ZipException {
        if (zipModel == null) {
            throw new ZipException("zip model is null, cannot calculate total work for merge op");
        }
        progressMonitor.setCurrentOperation(4);
        progressMonitor.setFileName(zipModel.getZipFile());
        progressMonitor.setTotalWork(calculateTotalWorkForMergeOp(zipModel));
        progressMonitor.setState(1);
    }

    private long calculateTotalWorkForMergeOp(ZipModel zipModel) throws ZipException {
        long fileLengh = 0;
        if (zipModel.isSplitArchive()) {
            int noOfThisDisk = zipModel.getEndCentralDirRecord().getNoOfThisDisk();
            String zipFile = zipModel.getZipFile();
            for (int i = 0; i <= noOfThisDisk; i++) {
                fileLengh += Zip4jUtil.getFileLengh(new File(zipModel.getEndCentralDirRecord().getNoOfThisDisk() == 0 ? zipModel.getZipFile() : zipFile.substring(0, zipFile.lastIndexOf(".")) + ".z01"));
            }
        }
        return fileLengh;
    }
}
