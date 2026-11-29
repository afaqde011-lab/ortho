package com.sun.activation.viewers;

import java.awt.Dimension;
import java.awt.Image;
import java.awt.MediaTracker;
import java.awt.Panel;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import javax.activation.CommandObject;
import javax.activation.DataHandler;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class ImageViewer extends Panel implements CommandObject {
    private ImageViewerCanvas canvas;
    private Image image = null;
    private DataHandler _dh = null;
    private boolean DEBUG = false;

    public ImageViewer() {
        this.canvas = null;
        ImageViewerCanvas imageViewerCanvas = new ImageViewerCanvas();
        this.canvas = imageViewerCanvas;
        add(imageViewerCanvas);
    }

    private void setInputStream(InputStream inputStream) throws IOException {
        MediaTracker mediaTracker = new MediaTracker(this);
        byte[] bArr = new byte[LockFreeTaskQueueCore.MIN_ADD_SPIN_CAPACITY];
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        while (true) {
            int i = inputStream.read(bArr);
            if (i <= 0) {
                break;
            } else {
                byteArrayOutputStream.write(bArr, 0, i);
            }
        }
        inputStream.close();
        Image imageCreateImage = getToolkit().createImage(byteArrayOutputStream.toByteArray());
        this.image = imageCreateImage;
        mediaTracker.addImage(imageCreateImage, 0);
        try {
            mediaTracker.waitForID(0);
            mediaTracker.waitForAll();
            if (mediaTracker.statusID(0, true) != 8) {
                System.out.println(new StringBuffer().append("Error occured in image loading = ").append(mediaTracker.getErrorsID(0)).toString());
            }
            this.canvas.setImage(this.image);
            if (this.DEBUG) {
                System.out.println("calling invalidate");
            }
        } catch (InterruptedException unused) {
            throw new IOException("Error reading image data");
        }
    }

    public void addNotify() {
        super.addNotify();
        invalidate();
        validate();
        doLayout();
    }

    public Dimension getPreferredSize() {
        return this.canvas.getPreferredSize();
    }

    @Override // javax.activation.CommandObject
    public void setCommandContext(String str, DataHandler dataHandler) throws IOException {
        this._dh = dataHandler;
        setInputStream(dataHandler.getInputStream());
    }
}
